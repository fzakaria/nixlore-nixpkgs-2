From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Mon, 12 Oct 2020 17:37:27 +0000
Message-ID: <100066.rc503440515@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502940603@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502940603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r503440515
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -41,18 +41,16 @@
> [...]
>  
> -  # oce on aarch64 fails a test
> -  withOCE = oceSupport && !stdenv.isAarch64;
> -  withOCC = (withOCCT && !withOCE) || (oceSupport && stdenv.isAarch64);
> -
>    libraries = callPackages ./libraries.nix versionConfig.libVersion;
>  
> +  withOCC = assert (withOCCT && !withOCE) || (withOCE && stdenv.isAarch64); true;

I've taken this statement out and added an assertion to ensure occ and oce are not both enabled. Kicad doesn't actually impose this requirement on us; it simply uses occ if occ and oce are both requested:

```
option( KICAD_USE_OCE
    "Build tools and plugins related to OpenCascade Community Edition (default ON)"
    ON )

option( KICAD_USE_OCC
    "Build tools and plugins related to OpenCascade Technology (overrides KICAD_USE_OCE, default OFF)"
    OFF )
```

So, if you think it's better I can take out the assertion.
