From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 6.0.6
Date: Sat, 12 Nov 2022 03:28:02 +0000
Message-ID: <200379.rc1020668167@nixpkgs.nixlore.dev>
In-Reply-To: <200379.patch.65d0825892c7@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev> <200379.patch.65d0825892c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379#discussion_r1020668167
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/crater.nix b/nixos/modules/services/web-apps/crater.nix
> @@ -0,0 +1,121 @@
> [...]
> +  cfg = config.services.crater;
> +  fpm = config.services.phpfpm.pools.crater;
> +  package = pkgs.crater.override { dataDir = cfg.dataDir; };
> +in
> +{
> +  options.services.crater = {
> +
> +    enable = mkEnableOption (lib.mdDoc "Crater");

You should probably mention that the user still has to perform an install via the web ui after they enable this.
