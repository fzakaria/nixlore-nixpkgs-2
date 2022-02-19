From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.10
Date: Sat, 19 Feb 2022 14:29:42 +0000
Message-ID: <160548.rc810496901@nixpkgs.nixlore.dev>
In-Reply-To: <160548.rc810495054@nixpkgs.nixlore.dev>
References: <160548@nixpkgs.nixlore.dev> <160548.rc810495054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160548#discussion_r810496901
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tuntox/default.nix b/pkgs/tools/networking/tuntox/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "sha256-c/0OxUH8iw8nRuVg4Fszf6Z/JiEV+m0B2ofzy81uFu8=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ cscope gcc git libopus libtoxcore libsodium libevent libvpx python3 ];

Addressed with c830bee7ca0c1cc543d6753b52e9de8213f57f80.

Omitting `gcc` causes the following error:

```
$ nix-build $NIXPKGS -A tuntox
this derivation will be built:
  /nix/store/qynf5316b7z1xkbr6k4jawhm767rx5v7-tuntox-0.0.10.drv
building '/nix/store/qynf5316b7z1xkbr6k4jawhm767rx5v7-tuntox-0.0.10.drv'...
unpacking sources
unpacking source archive /nix/store/mgrj6laxx9wk0j8msfnd7bhschq84a0x-source
source root is source
patching sources
applying patch /nix/store/yp18wkbmndkc9wkwp0412bbrirkp9j86-a646402f42e120c7148d4de29dbdf5b09027a80a..365d2e5cbc0e3655fb64c204db0515f5f4cdf5a4.patch
patching file Makefile.mac
patching file mach.c
patching file mach.h
configuring
no configure script, doing nothing
building
Makefile.mac:19: warning: ignoring prerequisites on suffix rule definition
gcc -g  -I/nix/store/c14zp5411mam2hfs8cirwrixvdrlssh0-libtoxcore-0.2.13/include client.c -c -o client.o
make: gcc: No such file or directory
make: *** [Makefile.mac:19: client.o] Error 127
```
