From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make valgrind an optional dependency
Date: Tue, 30 Nov 2021 15:39:50 +0000
Message-ID: <147997.rc759404951@nixpkgs.nixlore.dev>
In-Reply-To: <147997.patch.f70fe3569278@nixpkgs.nixlore.dev>
References: <147997@nixpkgs.nixlore.dev> <147997.patch.f70fe3569278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147997#discussion_r759404951
X-GitHub-Login: jansol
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

I've seen multiple mentions that `? null` should not be used as parameters are lazily evaluated anyway and adding this fallback can mask other problems down the line.
