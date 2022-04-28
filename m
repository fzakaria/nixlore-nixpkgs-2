From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Thu, 28 Apr 2022 11:56:32 +0000
Message-ID: <169370.rc860801859@nixpkgs.nixlore.dev>
In-Reply-To: <169370.rc854497346@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.rc854497346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r860801859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
> @@ -5,62 +5,93 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
>    {
>      name = "pgadmin4";
>      meta.maintainers = with lib.maintainers; [ gador ];
>  
>      nodes.machine = { pkgs, ... }: {
>        imports = [ ./common/x11.nix ];
> +      # needed because pgadmin 6.8 will fail, if those dependencies get updated
> +      nixpkgs.overlays = [

If the overrideScope is required pgadmin should be not in pythonPackages and do them there. This will definitely bit rot over time and be forgotten when updating packages.
It also makes the test flawed and not well written because if it gets out of sync (which will definitely happen eventually) we are not testing what we are shipping.
