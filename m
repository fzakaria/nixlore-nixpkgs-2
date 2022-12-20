From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dumb-init: fix musl
Date: Tue, 20 Dec 2022 12:07:58 +0000
Message-ID: <206434.c1359265664@nixpkgs.nixlore.dev>
In-Reply-To: <206434@nixpkgs.nixlore.dev>
References: <206434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206434#issuecomment-1359265664
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[yuka@yaya:~/proj/nixpkgs]$ nix eval .#stdenv.hostPlatform.isStatic
false

[yuka@yaya:~/proj/nixpkgs]$ nix eval .#pkgsMusl.stdenv.hostPlatform.isStatic
false

[yuka@yaya:~/proj/nixpkgs]$ nix eval .#pkgsStatic.stdenv.hostPlatform.isStatic
true

[yuka@yaya:~/proj/nixpkgs]$ nix build .#hello

[yuka@yaya:~/proj/nixpkgs]$ file result/bin/hello
result/bin/hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/ld-linux-x86-64.so.2, for GNU/Linux 3.10.0, not stripped

[yuka@yaya:~/proj/nixpkgs]$ nix build .#pkgsMusl.hello

[yuka@yaya:~/proj/nixpkgs]$ file result/bin/hello
result/bin/hello: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/w47181p6h6vchwq98yqk9sc3z4s9pxvq-musl-1.2.3/lib/ld-musl-x86_64.so.1, not stripped

[yuka@yaya:~/proj/nixpkgs]$ nix build .#pkgsStatic.hello

[yuka@yaya:~/proj/nixpkgs]$ file result/bin/hello
result/bin/hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, not stripped

[yuka@yaya:~/proj/nixpkgs]$ nix build .#dumb-init

[yuka@yaya:~/proj/nixpkgs]$ file result/bin/dumb-init 
result/bin/dumb-init: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, for GNU/Linux 3.10.0, stripped
##### ^ This should be dynamically linked

[yuka@yaya:~/proj/nixpkgs]$ nix build .#pkgsMusl.dumb-init

[yuka@yaya:~/proj/nixpkgs]$ file result/bin/dumb-init 
result/bin/dumb-init: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped
##### ^ This should be dynamically linked

[yuka@yaya:~/proj/nixpkgs]$ nix build .#pkgsStatic.dumb-init

[yuka@yaya:~/proj/nixpkgs]$ file result/bin/dumb-init 
result/bin/dumb-init: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped

[yuka@yaya:~/proj/nixpkgs]$
