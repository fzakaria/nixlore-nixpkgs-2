From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: allow non-clang compilers to use gccForLibs codepath
Date: Sat, 18 Feb 2023 09:18:33 +0000
Message-ID: <216232.rc1110936269@nixpkgs.nixlore.dev>
In-Reply-To: <216232.patch.6b6c06e5d725@nixpkgs.nixlore.dev>
References: <216232@nixpkgs.nixlore.dev> <216232.patch.6b6c06e5d725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216232#discussion_r1110936269
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -18,6 +17,9 @@
>  , isGNU ? false, isClang ? cc.isClang or false, gnugrep ? null
>  , buildPackages ? {}
>  , libcxx ? null
> +, gccForLibs ? if useCcForLibs then cc else null
> +# same as `gccForLibs`, but generalized beyond clang
> +, useCcForLibs ? isClang || (cc.passthru.enableNixDrivenBootstrap or false)

Worth leaving `cc.passthru.enableNixDrivenBootstrap` out for now in this PR? Otherwise looks OK.
