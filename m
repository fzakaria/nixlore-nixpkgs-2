From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Tue, 01 Mar 2022 13:54:42 +0000
Message-ID: <162093.rc816788189@nixpkgs.nixlore.dev>
In-Reply-To: <162093.patch.32dbdc4388bf@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.patch.32dbdc4388bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r816788189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -1,65 +1,72 @@
> [...]
>  , enableGetAssets ? false, libxml2 ? null
> +, enableHpack ? false, jansson ? null
>  , enableJemalloc ? false, jemalloc ? null
> -, enableApp ? with stdenv.hostPlatform; !isWindows && !isStatic
>  , enablePython ? false, python ? null, cython ? null, ncurses ? null, setuptools ? null
> +
> +# Unit tests ; on Darwin CUnit brings an additional dependency on ncurses which is inconvenient here
> +, enableTests ? (!stdenv.isDarwin), cunit ? null, tzdata ? null

```suggestion
, enablePython ? false, python, cython, ncurses, setuptools

# Unit tests ; on Darwin CUnit brings an additional dependency on ncurses which is inconvenient here
, enableTests ? (!stdenv.isDarwin), cunit, tzdata
```
