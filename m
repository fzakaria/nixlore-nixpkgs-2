From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Wed, 03 Nov 2021 16:11:21 +0000
Message-ID: <144452.rc742104960@nixpkgs.nixlore.dev>
In-Reply-To: <144452.patch.07345f8757eb@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev> <144452.patch.07345f8757eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#discussion_r742104960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -97,13 +112,9 @@ stdenv.mkDerivation {
> [...]
> -    perl
> -    texinfo
> -  ] ++ (lib.optionals stdenv.targetPlatform.isiOS [
> -    autoreconfHook
> -  ]) ++ lib.optionals stdenv.targetPlatform.isVc4 [ flex ];
> +  nativeBuildInputs = [ bison perl texinfo ]
> +    ++ (lib.optional stdenv.targetPlatform.isiOS autoreconfHook)
> +    ++ (lib.optional (with stdenv.targetPlatform; isVc4 || isXtensa) flex);

```suggestion
    ++ lib.optional stdenv.targetPlatform.isiOS autoreconfHook
    ++ lib.optional (with stdenv.targetPlatform; isVc4 || isXtensa) flex;
```
