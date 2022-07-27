From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 27 Jul 2022 03:48:55 +0000
Message-ID: <182058.rc930591916@nixpkgs.nixlore.dev>
In-Reply-To: <182058.patch.3c017440b41e@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev> <182058.patch.3c017440b41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#discussion_r930591916
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -31,169 +31,182 @@ let
> [...]
> -          aarch64-darwin =
> -            let
> -              bootstrap = import ../stdenv/darwin/make-bootstrap-tools.nix { system = "x86_64-darwin"; crossSystem = "aarch64-darwin"; };
> -            in {
> -              # Distribution only for now
> -              inherit (bootstrap) dist;
> -            };
> +    let nonPackageJobs =

The multiply-nested `lets` here are getting hard to read, and not really necessary... please consider cherry-picking 2dd9e12478a3ed69a80ecc986696c7cc6059d4b1
