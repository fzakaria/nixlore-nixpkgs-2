From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Thu, 28 Apr 2022 14:07:17 +0000
Message-ID: <169370.rc860936270@nixpkgs.nixlore.dev>
In-Reply-To: <169370.rc854497346@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.rc854497346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r860936270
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

> So, if I understand you correctly, the `nixpkgs.overlays` must be removed here from the test and the `overrideScope` from the pgadmin.nix derivation must be imported here?

I took a second, deeper look and how it is right now not necessarily but if you would run the test standalone it wouldn't use the python env from pgadmin, so we still need to change it.

I think the easiest way would be to passthru the right things from pgadmin and use them in the test.
