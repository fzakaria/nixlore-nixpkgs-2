From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sanic: unbreak on Darwin
Date: Mon, 20 Feb 2023 21:20:18 +0000
Message-ID: <217311.rc1112327034@nixpkgs.nixlore.dev>
In-Reply-To: <217311.rc1112324785@nixpkgs.nixlore.dev>
References: <217311@nixpkgs.nixlore.dev> <217311.rc1112324785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217311#discussion_r1112327034
X-GitHub-Login: simonchatts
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

There are actually two whitespace corrections to make - I wasn't sure whether to include them, but I've pushed them both now. Thanks for the review!!
