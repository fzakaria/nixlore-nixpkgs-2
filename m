From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sun, 18 Dec 2022 00:20:34 +0000
Message-ID: <201734.rc1051502364@nixpkgs.nixlore.dev>
In-Reply-To: <201734.rc1051491736@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev> <201734.rc1051491736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1051502364
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -17,11 +17,16 @@ let
> [...]
>        ff = f origArgs;
> +      args = lib.fix (lib.extends
> +        (_: previousAttrs: {
> +          passthru = (previousAttrs.passthru or { }) // {
> +            overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
> +          };
> +        })
> +        (_: origArgs));

We should probably bench this manually anyway, since cross is not part of ofborg's eval I think.
