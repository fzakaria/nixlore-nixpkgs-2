From: "maxaudron" <maxaudron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Wed, 01 Nov 2023 13:50:43 +0000
Message-ID: <259357.rc1378829401@nixpkgs.nixlore.dev>
In-Reply-To: <259357.rc1358041762@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.rc1358041762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1378829401
X-GitHub-Login: maxaudron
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

I've switched it over to using dataDir in a separate commit keeping the functionality of setting a custom dataDir and user intact.
