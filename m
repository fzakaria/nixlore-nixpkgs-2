From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make valgrind an optional dependency
Date: Tue, 30 Nov 2021 16:13:08 +0000
Message-ID: <147997.rc759437935@nixpkgs.nixlore.dev>
In-Reply-To: <147997.rc759404951@nixpkgs.nixlore.dev>
References: <147997@nixpkgs.nixlore.dev> <147997.rc759404951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147997#discussion_r759437935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -28,6 +27,8 @@
>  , makeFontsConf
>  , callPackage
>  , nixosTests
> +, withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind
> +, valgrind ? null

This masks for example if an undefined variable is used and this is not required for this to function properly. valgrind is also defined on darwin and it theoretical it must also eval on all platforms but since nix is lazy, how @jansol already wrote, it is not even evaled beyond the point that the package exists.

```suggestion
, valgrind
```
