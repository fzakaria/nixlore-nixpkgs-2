From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 16 May 2022 16:22:22 +0000
Message-ID: <172736.rc873923889@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc873863466@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc873863466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r873923889
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,173 @@ rec {
> [...]
> +
> +          # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/build/local-derivation-goal.cc#L1027-L1030
> +          # PATH = "/path-not-set";
> +          # Allows calling bash and `buildDerivation` as the Cmd
> +          PATH = staticPath;
> +
> +          # https://github.com/NixOS/nix/blob/2.8.0/src/libstore/build/local-derivation-goal.cc#L1032-L1038
> +          HOME = "/homeless-shelter";

Hmm, what about defaulting to sandbox-like, but documenting how it can be made more shell-like. This would then probably involve setting up custom mounts for the home and source directory. I think this is the only way it can work for docker (since it's a sandbox by default), opt-in impurities.
