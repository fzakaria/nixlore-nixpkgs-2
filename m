From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Fri, 29 Apr 2022 09:09:43 +0000
Message-ID: <170813.rc861623505@nixpkgs.nixlore.dev>
In-Reply-To: <170813.rc861489905@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev> <170813.rc861489905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r861623505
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

Maybe:
- `wheelDepsHook` (removing the `Versions` since `removePythonDeps` doesn't affect versions)
- `wheelDepsUtilsHook`
- `wheelFixDepsHook`

Not sure. Quite like the last one, but I know that the name `Fix` is kinda controversial in this context 😅 .
