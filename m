From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Wed, 17 Aug 2022 10:38:40 +0000
Message-ID: <186484.rc947768233@nixpkgs.nixlore.dev>
In-Reply-To: <186484.rc946778171@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.rc946778171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r947768233
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
> @@ -75,10 +74,10 @@ let majorVersion = "12";
> [...]
>        ++ optional langD ../libphobos.patch
> -      ++ optionals (targetPlatform.libc == "serenitylibc") (
> -        (builtins.filter (lib.hasSuffix ".patch") (lib.filesystem.listFilesRecursive "${serenity.bootstrap-source}/Toolchain/Patches/gcc"))
> -        ++ [ ./serenity-libtool-enable-shared-library-support.patch ]
> -      )
> +      ++ optionals (targetPlatform.libc == "serenitylibc") [
> +        ./serenity-support.patch
> +        ./serenity-libtool-enable-shared-library-support.patch

> Just be sure this is in a conditional block tied to the libtool version so it doesn't need to be patched again when this is applied upstream in a new release metal

I think we don't do that in nixpkgs. Probably mainly so we don't carry around patches that aren't needed anymore.
We often apply patches unconditionally, even though they'd only be needed on a specific platform, for the same reason.
