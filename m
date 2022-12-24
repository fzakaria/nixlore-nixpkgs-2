From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: fix env vars not being passed verbatim in job wrappers
Date: Sat, 24 Dec 2022 01:25:08 +0000
Message-ID: <179899.rc1056710809@nixpkgs.nixlore.dev>
In-Reply-To: <179899.patch.920bfda35134@nixpkgs.nixlore.dev>
References: <179899@nixpkgs.nixlore.dev> <179899.patch.920bfda35134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179899#discussion_r1056710809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -551,4 +551,6 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - `haskellPackages.callHackage` and `haskellPackages.callCabal2nix` (and related functions) no longer keep a reference to the `cabal2nix` call used to generate them. As a result, they will be garbage collected more often.
>  
> +- `services.borgbackup`: In the borg job wrapper, environment variables are now passed verbatim to the borg process, so that its process environment is the same as in the systemd service. Previously, vars were expanded in the Nix build environment for the job wrapper.

We want to move this to the 23.05 release notes
