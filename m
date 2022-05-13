From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 14:48:55 +0000
Message-ID: <172736.rc872483769@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872059199@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872059199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872483769
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,177 @@ rec {
> [...]
> +
> +          # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/build/local-derivation-goal.cc#L1040-L1044
> +          NIX_STORE = storeDir;
> +
> +          # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/build/local-derivation-goal.cc#L1046-L1047
> +          # TODO: Make configurable?
> +          NIX_BUILD_CORES = "1";
> +

It can't be overridden right now, do you think this should be another parameter to `buildDerivationImage`?

I guess this can already be configured by running `NIX_BUILD_CORES=` within the actual shell
