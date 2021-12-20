From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcHEAD: refine enableDwarf platform condition for darwin
Date: Mon, 20 Dec 2021 10:45:46 +0000
Message-ID: <150177.rc772261317@nixpkgs.nixlore.dev>
In-Reply-To: <150177.patch.5d1fb68d8215@nixpkgs.nixlore.dev>
References: <150177@nixpkgs.nixlore.dev> <150177.patch.5d1fb68d8215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150177#discussion_r772261317
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -12,9 +12,10 @@
>    libffi ? null
>  
>    # Libdw.c only supports x86_64, i686 and s390x
> -, enableDwarf ? stdenv.targetPlatform.isx86 &&
> -                !stdenv.targetPlatform.isDarwin &&
> -                !stdenv.targetPlatform.isWindows
> +, enableDwarf ? (stdenv.targetPlatform.isx86 ||
> +                 stdenv.targetPlatform.isS390) &&

Sorry for another roundtrip, but I think we need to check

```suggestion
                 stdenv.targetPlatform.parsed.cpu.name == "s390x") &&
```

instead, since `isS390` is true for `s390` and `s390x`, but Libdw.c only explicitly supports `s390x`. Wdyt?
