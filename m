From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Tue, 07 Feb 2023 12:01:43 +0000
Message-ID: <215110.rc1098568820@nixpkgs.nixlore.dev>
In-Reply-To: <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.patch.a380674d85f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1098568820
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -200,23 +158,112 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +    speaklater3
> +  ];
>  
>    passthru.tests = {
> -    standalone = nixosTests.pgadmin4-standalone;
> -    # regression and function tests of the package itself
> -    package = import ../../../../nixos/tests/pgadmin4.nix { inherit pkgs buildDeps; pythonEnv = pythonPackages; };
> +    pgadmin = nixosTests.pgadmin4;

```suggestion
    inherit (nixosTests) pgadmin4;
```
