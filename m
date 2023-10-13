From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Fri, 13 Oct 2023 10:05:46 +0000
Message-ID: <259357.rc1358061684@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1358061684
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -10,89 +10,406 @@ let
> [...]
> +
> +                  pgsql = mkOption {
> +                    description = ''
> +                      Configuration for PostgreSQL Connection if `''${services.quassel.settings.db.type}` is set to "PostgreSQL".
> +
> +                      TCP and UNIX Sockets are supported
> +                    '';
> +                    default = null;

This API is a bit weird. If you want to use the default postgres configuration, you'd have to write

```nix
services.quassel.settings.db = {
  type = "PostgreSQL";
  pgsql = {};
};
```

I think it would be a lot better if we just flattened all the options in `pgsql` to be `db` options, and just ignore them if the chosen database type is sqlite. Or keep the namespacing, but at least not make it nullable.
