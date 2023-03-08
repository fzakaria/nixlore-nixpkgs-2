From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: add aarch64-linux support
Date: Wed, 08 Mar 2023 00:41:27 +0000
Message-ID: <220001.rc1128802336@nixpkgs.nixlore.dev>
In-Reply-To: <220001.rc1128794568@nixpkgs.nixlore.dev>
References: <220001@nixpkgs.nixlore.dev> <220001.rc1128794568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220001#discussion_r1128802336
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -71,7 +77,7 @@ in stdenv.mkDerivation (finalAttrs: rec {
>  
>    sourceRoot = "${dirname}${lib.optionalString stdenv.isDarwin ".app"}";
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform.system != "aarch64-linux";

The check phase just hangs. I don't know why, but I've seen [this](https://mailmanbroy.informatik.tu-muenchen.de/pipermail/isabelle-dev/2021-November/017554.html) which says that a few proofs in HOL-SMT_Examples don't work on arm64-linux.
