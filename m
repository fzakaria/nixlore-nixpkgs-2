From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Apr 2021 17:04:42 +0000
Message-ID: <119110.rc611217462@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.1bdb503184ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r611217462
X-GitHub-Login: mohe2015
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

what about setting the values in redis.host, redis.port, redis.socket conditionally on createLocally? Then this could be simplified to just check for passwordFile (and maybe password and auth could be set unconditionally but I don't know if that works)?
