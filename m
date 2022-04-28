From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Thu, 28 Apr 2022 12:00:42 +0000
Message-ID: <169370.rc860805255@nixpkgs.nixlore.dev>
In-Reply-To: <169370.rc854497346@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.rc854497346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r860805255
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

What else would you suggest?
pgadmin will not start with the newer packaged versions and needs the older versions. Even if the overrides bit-rots and I forget about the overrides here: pgadmin is a leaflet packag and the tests will catch any build- and runtime errors due to the then-stale overrides.
