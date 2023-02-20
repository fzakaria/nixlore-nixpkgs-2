From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sanic: unbreak on Darwin
Date: Mon, 20 Feb 2023 21:17:22 +0000
Message-ID: <217311.rc1112324785@nixpkgs.nixlore.dev>
In-Reply-To: <217311.patch.18960858789d@nixpkgs.nixlore.dev>
References: <217311@nixpkgs.nixlore.dev> <217311.patch.18960858789d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217311#discussion_r1112324785
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +, doCheck ? !stdenv.isDarwin # on Darwin, tests fail but pkg still works
>  , fetchFromGitHub
>  , gunicorn
>  , httptools
>  , multidict
>  , pytest-asyncio
> - ,pytestCheckHook
> + , pytestCheckHook

```suggestion
, pytestCheckHook
```
