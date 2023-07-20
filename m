From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix ukify (to cross compile)
Date: Thu, 20 Jul 2023 20:57:15 +0000
Message-ID: <244531.c1644595212@nixpkgs.nixlore.dev>
In-Reply-To: <244531@nixpkgs.nixlore.dev>
References: <244531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244531#issuecomment-1644595212
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
uki> Host arch 'x86_64', EFI arch 'x64'
uki> Kernel version not specified, starting autodetection 😖.
uki> Real-Mode Kernel Header magic not found
uki> + aarch64-unknown-linux-gnu-readelf --notes /nix/store/3hf8z1sz22fj4dd0jmfimivdi3jhhx1g-linux-aarch64-unknown-linux
-gnu-6.1.38/Image
uki> readelf: Error: Not an ELF file - it has the wrong magic bytes at the start
uki> Found uname version: 6.1.38
uki> + aarch64-unknown-linux-gnu-objcopy /nix/store/l606lw5iv7yq1rgza5kaq600c97kp97z-systemd-aarch64-unknown-linux-gnu-2
53.5/lib/systemd/boot/efi/linuxaa64.efi.stub --add-section .osrel=/nix/store/g00m6f2rcj6jamlwfscv1hd9m7w0q9id-etc/etc/os
-release --set-section-flags .osrel=data,readonly --add-section .cmdline=/build/tmp.cmdlinex702jk_a --set-section-flags
.cmdline=data,readonly --add-section .initrd=/nix/store/a4qi0wj2qj0p7pn5il2vggdk64mm9rjm-initrd-linux-aarch64-unknown-li
nux-gnu-6.1.38/initrd --set-section-flags .initrd=data,readonly --add-section .uname=/build/tmp.uname34iq7pom --set-sect
ion-flags .uname=data,readonly --add-section .linux=/nix/store/3hf8z1sz22fj4dd0jmfimivdi3jhhx1g-linux-aarch64-unknown-li
nux-gnu-6.1.38/Image --set-section-flags .linux=code,readonly /nix/store/s1ppa95d2afz6vsqwklrxpa45rx525m4-uki/uki --chan
ge-section-vma .osrel=0x11000 --change-section-vma .cmdline=0x12000 --change-section-vma .initrd=0x13000 --change-sectio
n-vma .uname=0x94b000 --change-section-vma .linux=0x94c000
uki> Wrote unsigned /nix/store/s1ppa95d2afz6vsqwklrxpa45rx525m4-uki/uki
```
```
$ file /nix/store/s1ppa95d2afz6vsqwklrxpa45rx525m4-uki/uki
/nix/store/s1ppa95d2afz6vsqwklrxpa45rx525m4-uki/uki: PE32+ executable (EFI application) Aarch64 (stripped to external PDB), for MS Windows, 7 sections
```

Don't know if its correct because i don't know anything about uki
