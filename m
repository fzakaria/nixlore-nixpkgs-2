From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolibarr: init at 15.0.3, nixos/dolibarr: init
Date: Sat, 03 Sep 2022 23:01:49 +0000
Message-ID: <189635.rc962210414@nixpkgs.nixlore.dev>
In-Reply-To: <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
References: <189635@nixpkgs.nixlore.dev> <189635.patch.c2563fe47629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189635#discussion_r962210414
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -0,0 +1,315 @@
> [...]
> +      pkgs.writeText filename ''
> +        <?php
> +        ${concatStringsSep "\n" (mapAttrsToList (k: v: "\$${k} = ${toStr k v};") settings)}
> +      '';
> +
> +  # see https://github.com/Dolibarr/dolibarr/blob/develop/htdocs/install/install.forced.sample.php for all possible values
> +  install = {
> +    force_install_noedit = 2; # was 1;

Sorry, can drop this comment.
