From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Fri, 22 Apr 2022 07:11:07 +0000
Message-ID: <169370.rc855830718@nixpkgs.nixlore.dev>
In-Reply-To: <169370.rc854497547@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.rc854497547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r855830718
X-GitHub-Login: FRidh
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

It's probably cleaner to put take the various *inputs then from `pgadmin4` and build a environment using those. No way to repeat packages that way.
