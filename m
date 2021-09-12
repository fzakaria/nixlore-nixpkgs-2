From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Spark: init module
Date: Sun, 12 Sep 2021 11:55:00 +0000
Message-ID: <137429.rc706825983@nixpkgs.nixlore.dev>
In-Reply-To: <137429.patch.71d15cf81660@nixpkgs.nixlore.dev>
References: <137429@nixpkgs.nixlore.dev> <137429.patch.71d15cf81660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137429#discussion_r706825983
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/spark/default.nix b/nixos/modules/services/cluster/spark/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +          environment = cfg.master.extra-environment // {
> +            SPARK_MASTER_HOST = cfg.master.bind;
> +            SPARK_CONF_DIR = cfg.confDir;
> +            SPARK_LOG_DIR = cfg.logDir;
> +          };
> +          serviceConfig = {
> +            Type = "forking";
> +            User = "spark";

Could you please add `Group` as well? It makes the behaviour more easily understood by a larger audience.
