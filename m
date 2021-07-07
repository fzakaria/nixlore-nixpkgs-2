From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Wed, 07 Jul 2021 08:37:28 +0000
Message-ID: <121903.c875408928@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-875408928
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what happens on M1:

```
$ qemu-system-aarch64 -accel hvf -m 2048 -cpu cortex-a57 -M virt,highmem=off -drive file=/opt/qemu-5.2.0/share/qemu/edk2-aarch64-code.fd,if=pflash,format=raw,readonly=on -drive file=ovmf_vars.fd,if=pflash,format=raw -serial telnet::4444,server,nowait -drive if=none,file=disk.qcow2,format=qcow2,id=hd0 -device virtio-blk-device,drive=hd0,serial="dummyserial" -device virtio-net-device,netdev=net0 -netdev user,id=net0 -vga none -device ramfb -cdrom ubuntu-20.04.2-live-server-arm64.iso -device usb-ehci -device usb-kbd -device usb-mouse -usb -monitor stdio                    

qemu-system-aarch64: -accel hvf: invalid accelerator hvf
$ qemu-system-aarch64 -accel help 
Accelerators supported in QEMU binary:
tcg
```

But of course while `tcg` works, it's ungodly slow when compared to near-native speed of using `hvf`.
