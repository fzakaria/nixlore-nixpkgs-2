From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sat, 03 Sep 2022 23:38:34 +0000
Message-ID: <189635.rc962212770@nixpkgs.nixlore.dev>
In-Reply-To: <189635.rc962210131@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev> <189635.rc962210131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#discussion_r962212770
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -0,0 +1,315 @@
> [...]
> +    services.phpfpm.pools.dolibarr = {
> +      inherit (cfg) user group;
> +      phpPackage = pkgs.php.buildEnv {
> +        # recommended by dolibarr web application
> +        extraConfig = ''
> +          session.use_strict_mode = 1
> +          session.cookie_samesite = "Lax"
> +          ; open_basedir = "${package}/htdocs, ${cfg.stateDir}"

Ah OK makes sense. Thanks!
