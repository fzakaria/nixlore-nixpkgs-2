From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry pi4B: can't boot on usb+gpt with 4TB drive (all ok on 8G usbkey)
Date: Wed, 05 May 2021 09:03:59 +0000
Message-ID: <114157.c832533290@nixpkgs.nixlore.dev>
In-Reply-To: <114157@nixpkgs.nixlore.dev>
References: <114157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114157#issuecomment-832533290
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference I tried:
* checking out `master` nixpkgs
* change uboot to 21.04
* recompile uboot with `LBA48` and `SYS_64_BIT_LBA` flags:

file: **pkgs/misc/uboot/default.nix**
```
   ubootRaspberryPi4_64bit = buildUBoot {
     defconfig = "rpi_4_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
+    extraMakeFlags = [ "CONFIG_LBA48=1" "CONFIG_SYS_64BIT_LBA=1" ];
     filesToInstall = ["u-boot.bin"];
   };
```

With a couple more things to let `master` compile the whole image for raspberry.  
The theory was that those two flags should enable usage of disks > 2.1TB in uboot.  
I am still unable to make it boot, the message is always the same, complaining about invalid GPT header signature

Suggestions on what I could try?
