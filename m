From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Wed, 05 Apr 2023 20:21:52 +0000
Message-ID: <214063.rc1158972706@nixpkgs.nixlore.dev>
In-Reply-To: <214063.patch.7532dbaa32f6@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.patch.7532dbaa32f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1158972706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/anuko-time-tracker.nix b/nixos/modules/services/web-apps/anuko-time-tracker.nix
> @@ -0,0 +1,356 @@
> [...]
> +
> +let
> +  cfg = config.services.anuko-time-tracker;
> +  configFile = pkgs.writeText "config.php" ''
> +    <?php
> +    // Set include path for PEAR and its modules, which we include in the distribution.
> +    // Updated for the correct location in the nix store.
> +    set_include_path('${pkgs.anuko-time-tracker}/WEB-INF/lib/pear' . PATH_SEPARATOR . get_include_path());

This should use the package option
