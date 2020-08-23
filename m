From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Sun, 23 Aug 2020 18:18:56 +0000
Message-ID: <94804.rc475249335@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc471787443@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc471787443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r475249335
X-GitHub-Login: roberth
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

It's only necessary for the daemon and only when its `2.3`. They can set it to `nixFlakes` just fine because that version does not need patching.
It's a temporary situation until `2.4` is released. At that point, I'll drop the whole patching business, so there's little point in improving this.
