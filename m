From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Mon, 17 Aug 2020 21:33:48 +0000
Message-ID: <94804.rc471787443@nixpkgs.nixlore.dev>
In-Reply-To: <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r471787443
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    nix.extraOptions = lib.addContextFrom checkNix ''
> +      # A store path that was missing at first may well have finished building,
> +      # even shortly after the previous lookup. This *also* applies to the daemon.
> +      narinfo-cache-negative-ttl = 0
> +    '';
> +    nix.package = mkIf cfg.patchNix patchedNix;

It might be better to use an overlay for this instead, because it will allow users to still specify e.g. `nix.package = pkgs.nixFlakes`, and the overlay can patch all of `pkgs.{nix,nixUnstable,nixFlakes}` (if necessary for each of them).
