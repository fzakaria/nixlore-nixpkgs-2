From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 03 Oct 2022 23:24:40 +0000
Message-ID: <172736.rc986312365@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc873863466@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc873863466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r986312365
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

This is now addressed. The user can specify a home directory themselves (using the `homeDirectory` option), but it defaults to `/build` (which is mutable, mirroring nix-shell). I also renamed the function back to `buildNixShellImage`, it's much clearer that way that it's mainly a nix-shell replacement
