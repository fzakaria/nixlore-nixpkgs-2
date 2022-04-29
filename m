From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Fri, 29 Apr 2022 08:37:49 +0000
Message-ID: <170813.rc861579924@nixpkgs.nixlore.dev>
In-Reply-To: <170813.rc861489905@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev> <170813.rc861489905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r861579924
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

My issue is that this hook already does two things (`relaxPythonDeps` and `removePythonDeps`). There are also some other user cases that I may or may not implement in the future if I found an actual reason for them to exist and they're common enough (for example, `setPythonDeps`).

So I would prefer a more generic name related to dependencies versions, but I concur with you that the current one is bad.
