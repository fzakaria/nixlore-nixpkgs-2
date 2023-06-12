From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Mon, 12 Jun 2023 03:54:14 +0000
Message-ID: <237151.rc1226057000@nixpkgs.nixlore.dev>
In-Reply-To: <237151.rc1225949739@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.rc1225949739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1226057000
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +      ln -s "${mpc}"        "${baseNameOf mpc.url}"
> +      ln -s "${mpfr}"       "${baseNameOf mpfr.url}"
> +    )
> +    DJGPP_PREFIX=$out ./build-djgpp.sh ${buildVersion}
> +  '';
> +
> +  postInstall = ''
> +    cd $out/*-pc-msdosdjgpp/bin

The script generates some additional tools beyond the usual gcc ones, (ld, strip, etc.) and they end up in a secondary directory. The 'dxe*' ones are important so I lift them out here.

```
❯ find /nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0 | grep bin/ | sort
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/dxe3gen
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/.dxe3gen-wrapped
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/dxe3res
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/dxegen
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/.dxegen-wrapped
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/exe2coff
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-addr2line
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-ar
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-as
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-c++
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-c++filt
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-cpp
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-elfedit
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-g++
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gcc
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gcc-12.1.0
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gcc-ar
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gcc-nm
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gcc-ranlib
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gcov
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gcov-dump
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gcov-tool
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-gprof
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-ld
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-ld.bfd
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-lto-dump
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-nm
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-objcopy
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-objdump
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-ranlib
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-readelf
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-size
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-strings
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/i686-pc-msdosdjgpp-strip
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/bin/stubify
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/addr2line
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/ar
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/as
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/c++
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/c++filt
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/cpp
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/dxe3gen
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/dxe3res
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/dxegen
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/exe2coff
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/g++
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/gcc
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/ld
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/ld.bfd
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/nm
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/objcopy
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/objdump
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/ranlib
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/readelf
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/size
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/strings
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/strip
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/stubedit
/nix/store/sj11mv7k3yyjgvvcd8959zl07n6c5jvw-djgpp-12.1.0/i686-pc-msdosdjgpp/bin/stubify
```
