From: "gcoremans" <gcoremans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Sun, 08 Dec 2024 01:28:24 +0000
Message-ID: <154163.c2525370849@nixpkgs.nixlore.dev>
In-Reply-To: <154163@nixpkgs.nixlore.dev>
References: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-2525370849
X-GitHub-Login: gcoremans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a different error when attempting to crosscompile the linux_rpi2 kernel from x86_64 to armv7l:

```
  CC [M]  drivers/iio/adc/vf610_adc.o
  CC [M]  drivers/iio/adc/viperboard_adc.o
  CC [M]  drivers/iio/adc/xilinx-xadc-core.o
  CC [M]  drivers/iio/adc/xilinx-xadc-events.o
  CC [M]  drivers/iio/adc/sd_adc_modulator.o
  LD [M]  drivers/iio/industrialio.o
  LD [M]  drivers/iio/pressure/bmp280.o
  LD [M]  drivers/iio/pressure/st_pressure.o
  LD [M]  drivers/iio/adc/xilinx-xadc.o
  AR      built-in.a
  AR      vmlinux.a
  LD      vmlinux.o
  OBJCOPY modules.builtin.modinfo
  GEN     modules.builtin
  GEN     .vmlinux.objs
  MODPOST Module.symvers
ERROR: modpost: "__aeabi_uldivmod" [drivers/pwm/pwm-rp1.ko] undefined!
ERROR: modpost: "__aeabi_uldivmod" [drivers/media/platform/raspberrypi/rp1_cfe/rp1-cfe.ko] undefined!
ERROR: modpost: "__aeabi_ldivmod" [drivers/media/platform/raspberrypi/rp1_cfe/rp1-cfe.ko] undefined!
make[1]: *** [../scripts/Makefile.modpost:126: Module.symvers] Error 1
make: *** [../Makefile:1966: modpost] Error 2
```

I do not know if this is the same issue or a different bug affecting the linux_rpi2 kernel, as the suggested overlay posted here does not resolve it.
