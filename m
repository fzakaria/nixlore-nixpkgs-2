From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Wed, 20 Apr 2022 19:48:05 +0000
Message-ID: <169370.rc854497547@nixpkgs.nixlore.dev>
In-Reply-To: <169370.patch.709cc7066b63@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.patch.709cc7066b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r854497547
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

why is this environment needed? pgadmin should be wrapped with it
