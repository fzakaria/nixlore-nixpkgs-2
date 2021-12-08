From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osticket: add module
Date: Wed, 08 Dec 2021 12:58:52 +0000
Message-ID: <148959.rc764842596@nixpkgs.nixlore.dev>
In-Reply-To: <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev> <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959#discussion_r764842596
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
> @@ -0,0 +1,282 @@
> [...]
> +          mkdir -p $out/public
> +          php manage.php deploy ${
> +            optionalString cfg.withSetup "--setup"
> +          } -i $out/include $out/public
> +          chmod a+x $out/public/manage.php $out/public/api/cron.php $out/public/api/pipe.php
> +          mkdir -p $out/bin
> +          ln -s ../public/manage.php $out/bin/osticket_manage
> +          ln -s ../public/api/cron.php $out/bin/osticket_cron

No longer required if you accept my suggestion about the cron job.
