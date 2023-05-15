From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.pgadmin4: increase test coverage
Date: Mon, 15 May 2023 13:20:55 +0000
Message-ID: <229632.rc1193828677@nixpkgs.nixlore.dev>
In-Reply-To: <229632.patch.a95964adc1e0@nixpkgs.nixlore.dev>
References: <229632@nixpkgs.nixlore.dev> <229632.patch.a95964adc1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229632#discussion_r1193828677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
> @@ -40,8 +41,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
>      with subtest("Check pgadmin module"):
>        machine.wait_for_unit("postgresql")
>        machine.wait_for_unit("pgadmin")
> -      machine.wait_until_succeeds("curl -s localhost:5051")
> -      machine.wait_until_succeeds("curl -s localhost:5051/login | grep \"<title>pgAdmin 4</title>\" > /dev/null")
> +      machine.wait_until_succeeds("curl -sS localhost:5051")
> +      machine.wait_until_succeeds("curl -sS localhost:5051/login | grep \"<title>pgAdmin 4</title>\" > /dev/null")
> +      # check for missing support files (css, js etc). Should catch not-generated files during build. See e.g. Pull #229184

```suggestion
      # check for missing support files (css, js etc). Should catch not-generated files during build. See e.g. https://github.com/NixOS/nixpkgs/pull/229184
```
