From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sun, 18 Dec 2022 22:26:19 +0000
Message-ID: <201734.rc1051676718@nixpkgs.nixlore.dev>
In-Reply-To: <201734.rc1051491736@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev> <201734.rc1051491736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1051676718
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

![image](https://user-images.githubusercontent.com/56650223/208322630-fa18fbf5-baef-40a1-a21b-3bd6b89ca85f.png)
