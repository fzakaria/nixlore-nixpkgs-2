From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sat, 13 Aug 2022 19:51:23 +0000
Message-ID: <186484.rc945183826@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.495b1c0110c9@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.495b1c0110c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r945183826
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
> @@ -74,6 +75,10 @@ let majorVersion = "12";
>          sha256 = "sha256-JqCGJAfbOxSmkNyq49aFHteK/RFsCSLQrL9mzUCnaD0=";
>        })
>        ++ optional langD ../libphobos.patch
> +      ++ optionals (targetPlatform.libc == "serenitylibc") (
> +        (builtins.filter (lib.hasSuffix ".patch") (lib.filesystem.listFilesRecursive "${serenity.bootstrap-source}/Toolchain/Patches/gcc"))

These patches need to be listed manually, as they are inside a derivation – we need to avoid import-from-derivation (building at eval time) in nixpkgs).
