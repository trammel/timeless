; No music driver

        .386p
code32  segment para public use32
        assume cs:code32, ds:code32

include pmode.inc

public  _none_data

;±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
; DATA
;±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
align 4
_none_data      dd      _ret, _ret, _ret, _ret, _ret, _ret, _ret, _ret, _ret
                db      00000001b       ; info bitmap
                                        ;  bit 0: 0=system RAM, 1=card RAM
                                        ;  bit 1: port needed
                                        ;  bit 2: IRQ number needed
                                        ;  bit 3: DMA number needed
                db      'No soundcard',0,'$'

code32  ends
        end

