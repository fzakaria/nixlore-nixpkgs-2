From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli, docker-compose: add to python3Packages
Date: Tue, 04 May 2021 22:32:54 +0000
Message-ID: <121716.rc626152291@nixpkgs.nixlore.dev>
In-Reply-To: <121716.rc626042699@nixpkgs.nixlore.dev>
References: <121716@nixpkgs.nixlore.dev> <121716.rc626042699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121716#discussion_r626152291
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-cli/default.nix b/pkgs/development/python-modules/aws-sam-cli/default.nix
> @@ -1,21 +1,36 @@
> [...]
> +, requests
> +, serverlessrepo
> +, tomlkit
> +, watchdog
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +buildPythonPackage rec {

Unfortunately, `nix-shell` appears to run the shellHooks, which includes setting the `$PYTHONPATH`... which is causing you some issues.
