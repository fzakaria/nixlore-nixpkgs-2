From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Tue, 16 Aug 2022 13:27:57 +0000
Message-ID: <186484.rc946778171@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.495b1c0110c9@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.495b1c0110c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r946778171
X-GitHub-Login: sternenseemann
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

cc @aakropotkin for the libtool-related patch
