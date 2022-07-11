From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcaudiolib: 1.1 -> 1.2
Date: Mon, 11 Jul 2022 17:19:25 +0000
Message-ID: <180863.rc918177630@nixpkgs.nixlore.dev>
In-Reply-To: <180863.patch.5c09c468587c@nixpkgs.nixlore.dev>
References: <180863@nixpkgs.nixlore.dev> <180863.patch.5c09c468587c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180863#discussion_r918177630
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcaudiolib/default.nix b/pkgs/development/libraries/pcaudiolib/default.nix
> @@ -1,33 +1,53 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "espeak-ng";
> -    repo = "pcaudiolib";
> -    rev = version;
> -    sha256 = "0c55hlqqh0m7bcb3nlgv1s4a22s5bgczr1cakjh3767rjb10khi0";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    hash = "sha256-ZG/HBk5DHaZP/H3M01vDr3M2nP9awwsPuKpwtalz3EE=";

is finalAttrs really useful here? someone would need to override the version and hash anyway. Also, it's awkward if you do something like `pcaudiolib.overrideAttrs(oldAttrs: { pname = "pcausiolib_cmake"; nativeBuildInputs = oldAttrs.nativeBuilInputs ++ [ cmake ]; })`. Now the `src.repo` is wrong.

I guess I'm saying that trying to get rid of the `rec` isn't a compelling use  case of `finalAttrs`. Especially not for src, where src FOD is semi-independent of the logic on how package it.
