From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Sat, 30 Apr 2022 12:18:22 +0000
Message-ID: <170813.rc862349709@nixpkgs.nixlore.dev>
In-Reply-To: <170813.rc861489905@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev> <170813.rc861489905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r862349709
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -161,8 +161,17 @@ in rec {
> [...]
>        substitutions = {
>          inherit pythonInterpreter;
> -    };
> -  } ./venv-shell-hook.sh) {});
> +      };
> +    } ./venv-shell-hook.sh) {});
> +
> +  wheelDepsVersionsHook = callPackage ({ wheel }:

Went with `pythonRelaxDeps` at the end. The reason is that `remove` is still a relaxation of the dependencies, and it made sense to be like this. However I also dropped the version from the name.

Hope this is a good name.
