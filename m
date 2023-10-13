From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Fri, 13 Oct 2023 10:50:46 +0000
Message-ID: <259357.rc1358103594@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1358103594
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -111,29 +428,74 @@ in
> [...]
> +        description = "Quassel IRC client daemon";
>  
>          wantedBy = [ "multi-user.target" ];
> -        after = [ "network.target" ] ++ optional config.services.postgresql.enable "postgresql.service"
> -                                     ++ optional config.services.mysql.enable "mysql.service";
> +        after = [ "network.target" ]
> +          ++ optional config.services.postgresql.enable "postgresql.service"
> +          ++ optional config.services.mysql.enable "mysql.service";

This is weird. The service depends on postgresql and mysql being started, if they just so happen to be enabled on the machine, irregardless of whether the service use them or not? mysql isn't even on the list of supported databases...

Either we just ignore the list altogether, like so many other modules do. Or, while it feels a bit overkill, something like the following could be possible:

```suggestion
          ++ optionals (builtins.all (b: b) [
            (cfg.settings.db.type == "PostgreSQL")
          	config.services.postgresql.enable
          	(builtins.elem cfg.settings.db.pgsql.hostname [
          		"localhost"
          		"/var/run/postgresql"
          		"/var/run/postgresql/"
          	]);
          ]) [ "postgresql.service" ];
```

I don't think the same should be done for ldap backends, as there are so many of them. Optionally a note could be added to the LDAP config that it won't be listed here, so the user should go and do it themselves
