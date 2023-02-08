From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Wed, 08 Feb 2023 10:22:18 +0000
Message-ID: <215110.rc1099933128@nixpkgs.nixlore.dev>
In-Reply-To: <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1099933128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -200,23 +157,114 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +      ''
> +      }
> +      ${optionalString (!server-mode) ''
> +      This version is build with SERVER_MODE set to False. It will require access to `~/.pgadmin/`. This version is suitable
> +      for single-user deployment or where access to `/var/lib/pgadmin` cannot be granted or the NixOS module cannot be used.
> +      This should NOT be used in combination with the NixOS module `pgadmin` as they will interfere.
> +      ''
> +      }

```suggestion
      ${if server-mode then ''
      This version is build with SERVER_MODE set to True (the default). It will require access to `/var/lib/pgadmin`
      and `/var/log/pgadmin`. This is the default version for the NixOS module `services.pgadmin`.
      This should NOT be used in combination with the `pgadmin4-desktopmode` package as they will interfere.
      '' else ''
      This version is build with SERVER_MODE set to False. It will require access to `~/.pgadmin/`. This version is suitable
      for single-user deployment or where access to `/var/lib/pgadmin` cannot be granted or the NixOS module cannot be used.
      This should NOT be used in combination with the NixOS module `pgadmin` as they will interfere.
      ''}
```
