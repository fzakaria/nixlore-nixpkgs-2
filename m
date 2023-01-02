From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Mon, 02 Jan 2023 11:56:25 +0000
Message-ID: <208196.rc1059989656@nixpkgs.nixlore.dev>
In-Reply-To: <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.patch.dbfe3bd2e70b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1059989656
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/default.nix b/nixos/modules/services/web-apps/kasmweb/default.nix
> @@ -0,0 +1,276 @@
> [...]
> +            postgresUser = cfg.postgres.user;
> +            postgresPassword = cfg.postgres.password;
> +            redisPassword = cfg.redisPassword;
> +            defaultUserPassword = cfg.defaultUserPassword;
> +            defaultAdminPassword = cfg.defaultAdminPassword;
> +            defaultManagerToken = cfg.defaulManagerToken;
> +            defaultRegistrationToken = cfg.defaulRegistrationToken;
> +            defaultGuacToken = cfg.defaulGuacToken;

```suggestion
            postgresUser = cfg.postgres.user;
            postgresPassword = cfg.postgres.password;
            inherit (cfg)
              sslCertificate
              sslCertificateKey
              redisPassword
              defaultUserPassword
              defaultAdminPassword
              defaultManagerToken
              defaultRegistrationToken
              defaultGuacToken;
```
