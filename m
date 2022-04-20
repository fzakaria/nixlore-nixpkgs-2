From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Wed, 20 Apr 2022 20:32:09 +0000
Message-ID: <169370.rc854530984@nixpkgs.nixlore.dev>
In-Reply-To: <169370.rc854497547@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.rc854497547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r854530984
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
> @@ -5,62 +5,93 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
> +
>        environment.systemPackages = with pkgs; [
>          pgadmin4
>          postgresql
> -        python-with-needed-packages
>          chromedriver
>          chromium
> +        (python3.withPackages

Yes, Pgadmin is wrapped.
But the tests (which are executed here, because they need a postgres server running) are not.
Also, Pgadmin is not wrapped with test python packages (such as testscenarios). 

I tried all kinds of things, but this is the only working solution I have found, which overrides the packages.
If you have any suggestions of how else to implement the regression tests, I'm open to them 🙂
