From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastnlo_toolkit: fix on darwin
Date: Tue, 09 Nov 2021 20:19:51 +0000
Message-ID: <145096.rc745988518@nixpkgs.nixlore.dev>
In-Reply-To: <145096.patch.14bbc387a9ff@nixpkgs.nixlore.dev>
References: <145096@nixpkgs.nixlore.dev> <145096.patch.14bbc387a9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145096#discussion_r745988518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -53,6 +38,10 @@ stdenv.mkDerivation rec {
>    preConfigure = ''
>      substituteInPlace ./fastnlotoolkit/Makefile.in \
>        --replace "-fext-numeric-literals" ""
> +
> +    # disable test that fails due to strict floating-point number comparison
> +    substituteInPlace ./check/Makefile.in \
> +      --replace "fnlo-tk-stattest.pl" ""

Might be more robust than patching Makefiles:

```suggestion
    echo "#!/usr/bin/env perl" > check/fnlo-tk-stattest.pl.in
    chmod +x check/fnlo-tk-stattest.pl.in
```
