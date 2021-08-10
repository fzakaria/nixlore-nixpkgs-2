From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Tue, 10 Aug 2021 12:45:08 +0000
Message-ID: <121406.rc685981245@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r685981245
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davical.nix b/nixos/modules/services/web-apps/davical.nix
> @@ -0,0 +1,236 @@
> [...]
> +    };
> +
> +    services.postgresql = {
> +      enable = true;
> +      authentication = ''
> +        local ${cfg.dbName} ${cfg.dbAppUser} trust
> +        local ${cfg.dbName} ${cfg.dbAdminUser} trust
> +      '';

Generally, if you're messing around with the `authentication`, option you might be doing it wrong. How about something like this instead:
```
services.postgresql.ensureDatabase = [ cfg.dbName ];
services.postgresql.ensureUsers = [
  { name = cfg.dbAppUser;
    ensurePermissions = {
      ...
    };
  }
];
```

See [services.postgresql.ensureUsers](https://search.nixos.org/options?channel=21.05&show=services.postgresql.ensureUsers&from=0&size=50&sort=relevance&query=services.postgresql.ensureUsers) for further details.
