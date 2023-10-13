From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Fri, 13 Oct 2023 09:46:49 +0000
Message-ID: <259357.rc1358041762@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1358041762
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> -      interfaces = mkOption {
> -        type = types.listOf types.str;
> -        default = [ "127.0.0.1" ];
> -        description = lib.mdDoc ''
> -          The interfaces the Quassel daemon will be listening to.  If `[ 127.0.0.1 ]`,
> -          only clients on the local host can connect to it; if `[ 0.0.0.0 ]`, clients
> -          can access it from any network interface.
> +      user = mkOption {

Does this service even need a user? Seems to me like it could run with `DynamicUser = true` and use its `StateDirectory` as a `dataDir`
