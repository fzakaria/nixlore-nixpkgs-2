From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 10 Oct 2022 23:04:34 +0000
Message-ID: <186462.rc991691572@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r991691572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      '';
> +
> +      # Only install lib and include. Lib must have the architecture
> +      installPhase = ''
> +      mkdir -p $out/lib/x86_64
> +      cp $NIX_BUILD_TOP/lib/jkOwnLib.a $out/lib/x86_64/
> +      cp $NIX_BUILD_TOP/lib/jkweb.a $out/lib/x86_64/
> +      cp -r $NIX_BUILD_TOP/inc $out/

```suggestion
        mkdir -p $out/lib/x86_64
        cp $NIX_BUILD_TOP/lib/jkOwnLib.a $out/lib/x86_64/
        cp $NIX_BUILD_TOP/lib/jkweb.a $out/lib/x86_64/
        cp -r $NIX_BUILD_TOP/inc $out/
```
Same with NIX_BUILD_TOP here. Hardcoding x86_64 here is definitely impure and should not be done as it breaks builds on any other platform.
