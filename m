From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Wed, 20 Apr 2022 11:12:48 +0000
Message-ID: <169343.rc854013671@nixpkgs.nixlore.dev>
In-Reply-To: <169343.rc854006825@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev> <169343.rc854006825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#discussion_r854013671
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -9,7 +9,7 @@
>  , vulkanDrivers ? ["auto"]
>  , eglPlatforms ? [ "x11" ] ++ lib.optionals stdenv.isLinux [ "wayland" ]
>  , OpenGL, Xplugin
> -, withValgrind ? !stdenv.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind-light, valgrind-light
> +, withValgrind ? !stdenv.isDarwin && (stdenv.buildPlatform == stdenv.hostPlatform) && lib.meta.availableOn stdenv.hostPlatform valgrind-light, valgrind-light

So I updated the code to check for `valgrind-light.meta.broken`. This should cover both cases: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/analysis/valgrind/default.nix#L102
