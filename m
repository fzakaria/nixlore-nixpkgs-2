From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Spark: init module
Date: Sun, 12 Sep 2021 15:23:23 +0000
Message-ID: <137429.rc706853485@nixpkgs.nixlore.dev>
In-Reply-To: <137429.rc706826134@nixpkgs.nixlore.dev>
References: <137429@nixpkgs.nixlore.dev> <137429.rc706826134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137429#discussion_r706853485
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/spark/default.nix b/nixos/modules/services/cluster/spark/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +            TimeoutSec = 300;
> +            StartLimitBurst=10;
> +            Restart = "always";
> +          };
> +        };
> +        spark-worker = lib.mkIf cfg.worker.enable {
> +          path = with pkgs; [ procps openssh nettools rsync ];
> +          description = "spark master service";

haha... I'll blame this on a coffee shortage. Fixing.
