From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Mon, 11 Oct 2021 15:54:30 +0000
Message-ID: <141242.c940151064@nixpkgs.nixlore.dev>
In-Reply-To: <141242@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#issuecomment-940151064
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> swtpm allows configuring the directories to use via the configure script:
> 
> ```
> Fine tuning of the installation directories:
>   --bindir=DIR            user executables [EPREFIX/bin]
>   --sbindir=DIR           system admin executables [EPREFIX/sbin]
>   --libexecdir=DIR        program executables [EPREFIX/libexec]
>   --sysconfdir=DIR        read-only single-machine data [PREFIX/etc]
>   --sharedstatedir=DIR    modifiable architecture-independent data [PREFIX/com]
>   --localstatedir=DIR     modifiable single-machine data [PREFIX/var]
>   --runstatedir=DIR       modifiable per-process data [LOCALSTATEDIR/run]
>   --libdir=DIR            object code libraries [EPREFIX/lib]
>   --includedir=DIR        C header files [PREFIX/include]
>   --oldincludedir=DIR     C header files for non-gcc [/usr/include]
>   --datarootdir=DIR       read-only arch.-independent data root [PREFIX/share]
>   --datadir=DIR           read-only architecture-independent data [DATAROOTDIR]
>   --infodir=DIR           info documentation [DATAROOTDIR/info]
>   --localedir=DIR         locale-dependent data [DATAROOTDIR/locale]
>   --mandir=DIR            man documentation [DATAROOTDIR/man]
>   --docdir=DIR            documentation root [DATAROOTDIR/doc/swtpm]
>   --htmldir=DIR           html documentation [DOCDIR]
>   --dvidir=DIR            dvi documentation [DOCDIR]
>   --pdfdir=DIR            pdf documentation [DOCDIR]
>   --psdir=DIR             ps documentation [DOCDIR]
> ```
> 
> Instead of substituting them after installation, we should set them properly beforehand.

Hm, doing so results in the derivation failing here to `mkdir` the state directory here https://github.com/stefanberger/swtpm/blob/ddc7521653385280d03fe2b0c2ea633ee058977e/samples/Makefile.am#L23 during the build, which seems undesirable.

Would this best be solved by patching this line out of Makefile.am?
