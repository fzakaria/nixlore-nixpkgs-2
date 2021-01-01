From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Fri, 01 Jan 2021 10:23:36 +0000
Message-ID: <89793.c753297739@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-753297739
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They remove `libgcc_s.so` and then replace it with
```
GROUP ( /%{_lib}/libgcc_s.so.1 libgcc.a )' > $FULLPATH/libgcc_s.so
```
If I am correct `libgcc_s.so` is actually a statically linked file despite the .so, and this line here merges the two libraries into a new one, which is I think also what they meant with the message I quoted.

We have  `libgcc_s.so` in the glibc store path, not in the gcc path. It is pulled in by the wrapper in the file `/nix/store/y78inja64xaaq6bx33nxn2h1lgw0jswk-gcc-wrapper-10.2.0/nix-support/libc-crt1-cflags` which contains
```
-B/nix/store/rqrklqsvw4ydpcg5kdcvn506fhcbqxk2-glibc-2.32-10/lib/
```
This is defined in `pkgs/build-support/cc-wrapper/default.nix`
```
echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
```
Note also the comment
```
# The "-B${libc_lib}/lib/" flag is a quick hack
```
