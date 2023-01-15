From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sun, 15 Jan 2023 03:48:26 +0000
Message-ID: <201734.rc1070495172@nixpkgs.nixlore.dev>
In-Reply-To: <201734.rc1051491736@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev> <201734.rc1051491736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1070495172
X-GitHub-Login: Artturin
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

current stats ![image](https://user-images.githubusercontent.com/56650223/212521945-0d8d3b02-acf3-4a00-b241-c531eb46c6db.png)
