From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Wed, 27 Apr 2022 18:39:27 +0000
Message-ID: <169370.rc860134301@nixpkgs.nixlore.dev>
In-Reply-To: <169370.rc854497346@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.rc854497346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r860134301
X-GitHub-Login: gador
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

This is already in the package in L74ff (`pgadmin4`). The override in the python package set need to be in the package, as well as here in the test. (Or do you know any way to re-use the `overrideScope` between derivations?)
 
Adding a test-flag to the pgadmin4 derivation is more work and more confusing than just adding the two test packages here in L71-L72 (`nixos/tests/pgadmin4`).
