From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 03 Oct 2022 23:26:36 +0000
Message-ID: <172736.rc986313167@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872059199@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872059199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r986313167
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

Users can't directly customize the `Env`, but they can set an environment variable as a derivation attribute, which would do the job. I think this currently works all as expected.
