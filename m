From: "ryanbooker" <ryanbooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Fri, 03 Mar 2023 12:10:34 +0000
Message-ID: <179701.c1453441121@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1453441121
X-GitHub-Login: ryanbooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you again for your help. Part of this is to aid my understanding/learning. So I'm happy to keep trying, though I appreciate the offer.

Re the `nix store` command, definitely only this works:
```
nix store ping --store 'ssh-ng://builder@localhost?ssh-key=/etc/nix/builder_ed25519'
```
If I include the arch it thinks it's part of the key path and fails.

However, on the `nix build` command, it is now finding the full builder definition that I have in `/etc/nix/nix.conf`, which does include the arch, etc.

Now we're getting close. I think it's all working as far as the `darwin.builder` goes. But there is an actual build error now (I've verified the same error is occurring on the Pi and on the builder:
```
error: build of '/nix/store/600mg4p4h448iyj28788cds6sjsncvwc-linux-5.15.84-1.20230106-modules-shrunk.drv' on 'ssh-ng://builder@localhost' failed: builder for '/nix/store/600mg4p4h448iyj28788cds6sjsncvwc-linux-5.15.84-1.20230106-modules-shrunk.drv' failed with exit code 1;
       last 10 log lines:
       >   copying dependency: /nix/store/4wj95ngckp0zg3ihyw5x62b0af39xkaj-linux-5.15.84-1.20230106-modules/lib/modules/5.15.84/kernel/drivers/message/fusion/mptscsih.ko.xz
       >   copying dependency: /nix/store/4wj95ngckp0zg3ihyw5x62b0af39xkaj-linux-5.15.84-1.20230106-modules/lib/modules/5.15.84/kernel/drivers/message/fusion/mptspi.ko.xz
       > root module: vmxnet3
       >   copying dependency: /nix/store/4wj95ngckp0zg3ihyw5x62b0af39xkaj-linux-5.15.84-1.20230106-modules/lib/modules/5.15.84/kernel/drivers/net/vmxnet3/vmxnet3.ko.xz
       > root module: vsock
       >   copying dependency: /nix/store/4wj95ngckp0zg3ihyw5x62b0af39xkaj-linux-5.15.84-1.20230106-modules/lib/modules/5.15.84/kernel/net/vmw_vsock/vsock.ko.xz
       > root module: simplefb
       >   builtin dependency: simplefb
       > root module: sun4i-drm
       > modprobe: FATAL: Module sun4i-drm not found in directory /nix/store/4wj95ngckp0zg3ihyw5x62b0af39xkaj-linux-5.15.84-1.20230106-modules/lib/modules/5.15.84
       For full logs, run 'nix log /nix/store/600mg4p4h448iyj28788cds6sjsncvwc-linux-5.15.84-1.20230106-modules-shrunk.drv'.
error: builder for '/nix/store/600mg4p4h448iyj28788cds6sjsncvwc-linux-5.15.84-1.20230106-modules-shrunk.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/fdqr3dv8c14i8gxf8wwrycv9xgbf6pc6-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/92hcy2ji71cp9liw8qah12b7479v6kf2-initrd-linux-5.15.84-1.20230106.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s82blwyr204yxr28c1jcqjddcrfmnvlq-nixos-system-nixos-23.05pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vbjighz5hv6hjqpsjwbyasai8y0fg73w-ext4-fs.img.zst.drv' failed to build
error: 1 dependencies of derivation '/nix/store/np5r3159q0acgl1c85gzpy02mji1calk-nixos-sd-image-23.05pre-git-aarch64-linux.img.drv' failed to build
```
Which appears to be this issue (link to preposed solution that I haven't tried yet):
https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-1350599022
