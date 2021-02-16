From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Tue, 16 Feb 2021 06:24:36 +0000
Message-ID: <113193.rc576574635@nixpkgs.nixlore.dev>
In-Reply-To: <113193.patch.1df80d2bade9@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.patch.1df80d2bade9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r576574635
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/diesel-cli/default.nix b/pkgs/development/tools/diesel-cli/default.nix
> @@ -9,11 +9,10 @@ assert lib.assertMsg (sqliteSupport == true || postgresqlSupport == true || mysq
> [...]
>    inherit (lib) optional optionals optionalString;
> -  features = ''
> -    ${optionalString sqliteSupport "sqlite"} \
> -    ${optionalString postgresqlSupport "postgres"} \
> -    ${optionalString mysqlSupport "mysql"} \
> -  '';
> +  features =
> +       optional sqliteSupport "sqlite"

```suggestion
  features = optional sqliteSupport "sqlite"
```
