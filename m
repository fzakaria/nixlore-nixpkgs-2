From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Fri, 29 Apr 2022 06:28:58 +0000
Message-ID: <170813.rc861489905@nixpkgs.nixlore.dev>
In-Reply-To: <170813.patch.e19019fe327a@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev> <170813.patch.e19019fe327a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r861489905
X-GitHub-Login: FRidh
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

What do you think about `wheelRelaxVersionsHook`. In my opinion it describes better what it does. Alternatively `pythonRelaxVersionsHook` since users not necessarily need to know about wheels. In that case, please prefix the variables also with `python` instead of `wheel`. Hopefully that makes it somewhat clear to users where these attributes are being used.
