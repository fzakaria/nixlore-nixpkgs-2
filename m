From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 08:35:53 +0000
Message-ID: <241973.rc1320723086@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320723086
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -13,6 +13,7 @@ let
>    usePostgresql = cfg.settings.database.name == "psycopg2";
>    hasLocalPostgresDB = let args = cfg.settings.database.args; in
>      usePostgresql && (!(args ? host) || (elem args.host [ "localhost" "127.0.0.1" "::1" ]));
> +  hasWorkers = cfg.workers.enable && (cfg.workers.config != { });

Is there any particular reason why you've added an `enable`-option here? I think checking for `workers != {}` would be sufficient (`config` should be moved one level up of course, but I think that's nicer anyways)
