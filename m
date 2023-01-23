From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discussion about PIE and golang
Date: Mon, 23 Jan 2023 09:54:08 +0000
Message-ID: <211951.c1400074087@nixpkgs.nixlore.dev>
In-Reply-To: <211951@nixpkgs.nixlore.dev>
References: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951#issuecomment-1400074087
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't see that this means much really unless they're known to be working?

I know that most packages in the pkgsMusl package set are working, since I have a laptop running NixOS with musl libc using the [musl-nixos overlay](https://cyberchaos.dev/cyberchaoscreatures/musl-nixos) with my normal desktop config.

demonstration that most applications do work (commands are run in the musl-nixos flake)
```
$ nix build .#hello

$ file result/bin/hello 
result/bin/hello: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

$ nix build .#htop

$ file result/bin/htop
result/bin/htop: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

$ nix build .#tmux

$ file result/bin/tmux 
result/bin/tmux: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

$ nix build .#fd

$ file result/bin/fd
result/bin/fd: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

$ nix build .#wofi

$ file result/bin/wofi 
result/bin/wofi: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

$ nix build .#wireshark

$ file result/bin/.wireshark-wrapped 
result/bin/.wireshark-wrapped: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

$ nix build .#gimp

$ file result/bin/.gimp-2.10-wrapped 
result/bin/.gimp-2.10-wrapped: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

$ nix build .#firefox-unwrapped

$ file result/lib/firefox/firefox
result/lib/firefox/firefox: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, BuildID[xxHash]=ac62824554ed4e46, not stripped

$ nix build .#libreoffice-fresh-unwrapped

$ file result/lib/libreoffice/program/oosplash 
result/lib/libreoffice/program/oosplash: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

$ nix build .#python3

$ file result/bin/python3.10
result/bin/python3.10: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, BuildID[sha1]=337ce6765b5183bce740c394ed4ba0728d9e6ad2, not stripped

$ nix build .#jdk17

$ file result/bin/java
result/bin/java: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/l4s97qxbavb0l4q8n6ivb23yxnly4b7a-musl-1.2.3/lib/ld-musl-x86_64.so.1, BuildID[sha1]=f0e6f39e40c10b5b951b9a2cf12c2b2bfdcf1d54, not stripped

$
```

So yeah it is really working everywhere (C, C++, Rust) except those few build tools _and_ haskellPackages, and now we have to decide if we want to support it in buildGoModule or explicitly disable it.
