From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Fri, 27 Aug 2021 09:56:21 +0000
Message-ID: <135667.rc697312458@nixpkgs.nixlore.dev>
In-Reply-To: <135667.rc696168671@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev> <135667.rc696168671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#discussion_r697312458
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -1221,6 +1221,25 @@ let
> [...]
> +    # The meta::cpan version of this module has been unmaintained from 2009
> +    # This uses an updated version from the ZBar repo that works with the current ZBar library
> +    src = "${pkgs.zbar.src}/perl";
> +    postPatch = ''
> +      substituteInPlace Makefile.PL --replace "-lzbar" "-L${pkgs.zbar.lib}/lib -lzbar"
> +      rm t/Processor.t
> +    '';
> +    buildInputs =[ TestMore ExtUtilsMakeMaker ];

Yeah, it has to do with the macOS xcode-tools `ld` _not_ being picked up instead of the Nix-provided `gcc` (which can also do linking.)  You can see this through calling `nix log` on the `perl5XXPackages.BarcodeZBar` derivation, or [through ofborg](https://logs.nix.ci/?attempt_id=610bb193-c2de-4dd2-9fdf-7f1988b8cf10&key=nixos%2Fnixpkgs.135667), e.g.

```
cc -c   -fno-common -DPERL_DARWIN -mmacosx-version-min=10.12 -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -DPERL_USE_SAFE_PUTENV -Wno-error=implicit-function-declaration -O3   -DVERSION=\"0.04\" -DXS_VERSION=\"0.04\"  "-I/nix/store/bbmc66vbfpyri3qink1mylhmk1h97a7n-perl-5.34.0/lib/perl5/5.34.0/darwin-thread-multi-2level/CORE"   ZBar.c
rm -f blib/arch/auto/Barcode/ZBar/ZBar.bundle
LD_RUN_PATH="/nix/store/1iiggnhv90xja3n3j76bvvzy0h18dx46-zbar-0.23.90-lib/lib" cc  -mmacosx-version-min=10.12 -bundle -undefined dynamic_lookup -L/no-such-path/lib -fstack-protector-strong  ZBar.o  -o blib/arch/auto/Barcode/ZBar/ZBar.bundle  \
   -L/nix/store/1iiggnhv90xja3n3j76bvvzy0h18dx46-zbar-0.23.90-lib/lib -lzbar   \
```
