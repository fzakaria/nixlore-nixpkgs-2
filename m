From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Pgadmin update 6.8, fix build breakage on master
Date: Fri, 22 Apr 2022 08:15:05 +0000
Message-ID: <169370.rc855898902@nixpkgs.nixlore.dev>
In-Reply-To: <169370.rc854497547@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev> <169370.rc854497547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370#discussion_r855898902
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

Yes, i totally agree. Unfortunately, I can't seem to get it to work.

What I tried:
- adding `pkgs.pgadmin4.propagatedBuildInputs` to  `environment.systemPackages = with pkgs; [ ]`
- adding `pkgs.pgadmin4.propagatedBuildInputs` to `(python3.withPackages (ps: with pythonPackages; [ ] `
- adding `pgadmin4` to `(python3.withPackages (ps: with pythonPackages; [ ] `
- trying to instigate a `nix-shell  -p pgadmin` within the VM (which would have all those dependencies linked)

At this point I am at a loss. I really don't like repeating the packages from the `pgadmin4` derivation, on the other hand 
this is the only way I got it to work.
I have looked at other `nixos/tests` examples but didn't find anything related.

Do you have any suggestions?
