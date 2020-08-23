From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Sun, 23 Aug 2020 19:23:19 +0000
Message-ID: <94804.rc475255301@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc471787443@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc471787443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r475255301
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

Ah so the intended flow is:
- User enables module
- Because `checkNix = true` by default and `patchNix = false`, user gets error that the Nix check failed and they need to use a version with a patch
- User sets `patchNix = true`, therefore overriding the default Nix version (or I guess it would error if the user also assigned `nix.package` in their config)

I guess that's fine
