From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Tue, 07 Feb 2023 12:03:35 +0000
Message-ID: <215110.rc1098570624@nixpkgs.nixlore.dev>
In-Reply-To: <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1098570624
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -200,23 +158,112 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +      python regression/runtests.py --pkg resql
> +
> +      runHook postCheck
> +    '';
> +
>    meta = with lib; {
> -    description = "Administration and development platform for PostgreSQL";
> +    description = "Administration and development platform for PostgreSQL${optionalString (!server-mode) ". Build with SERVER_MODE set to false"}";

Or just `Desktop Mode`/`Server Mode`?
