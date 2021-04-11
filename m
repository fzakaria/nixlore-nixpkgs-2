From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 18:15:38 +0000
Message-ID: <119110.rc611226122@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc611217462@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc611217462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611226122
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,355 @@
> [...]
> +          cat > /var/lib/peertube/config/local.yaml <<EOF
> +          ${lib.optionalString ((!databaseActuallyCreateLocally) && (cfg.database.passwordFile != null)) ''
> +          database:
> +            password: '$(cat ${cfg.database.passwordFile})'
> +          ''}
> +          ${lib.optionalString ((redisActuallyCreateLocally) && (cfg.redis.passwordFile == null)) ''
> +          redis:
> +            hostname:

The default value `hostname: 'localhost'` has a higher priority than `socket: '/run/redis/redis.sock'`. The value `hostname:` need to clear.
