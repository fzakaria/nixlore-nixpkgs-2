From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Mon, 05 Jul 2021 23:09:35 +0000
Message-ID: <122822.rc664151228@nixpkgs.nixlore.dev>
In-Reply-To: <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev> <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#discussion_r664151228
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ackee.nix b/nixos/modules/services/web-apps/ackee.nix
> @@ -0,0 +1,131 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    # Warn on outdated mongodb
> +    warnings = mkIf
> +      (cfg.settings.ACKEE_MONGODB == "mongodb://localhost:27017/ackee"
> +        && config.services.mongodb.enable == true

```suggestion
        && config.services.mongodb.enable
```
