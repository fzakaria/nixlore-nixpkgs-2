From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 15:03:51 +0000
Message-ID: <201859.rc1033656596@nixpkgs.nixlore.dev>
In-Reply-To: <201859.patch.d9fbb33f9296@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev> <201859.patch.d9fbb33f9296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#discussion_r1033656596
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -335,8 +335,14 @@ in with passthru; stdenv.mkDerivation ({
>        license = lib.licenses.psfl;
>        platforms = lib.platforms.all;
>        maintainers = with lib.maintainers; [ fridh ];
> -      # Higher priority than Python 3.x so that `/bin/python` points to `/bin/python2`
> -      # in case both 2 and 3 are installed.
> -      priority = -100;

Even with the recent patches for Python 2.7, we should probably go and give higher priority to Python 3 right now and see if something breaks.
