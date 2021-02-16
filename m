From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildRustPackage: factor out cargoCheckHook and cargoInstallHook
Date: Tue, 16 Feb 2021 07:04:45 +0000
Message-ID: <113193.rc576589426@nixpkgs.nixlore.dev>
In-Reply-To: <113193.rc576574635@nixpkgs.nixlore.dev>
References: <113193@nixpkgs.nixlore.dev> <113193.rc576574635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113193#discussion_r576589426
X-GitHub-Login: danieldk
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

Fine with me, I added the line break, so that all the `optional`s are aligned.
