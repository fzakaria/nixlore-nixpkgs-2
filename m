From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patool: local backport of `file` regression fix
Date: Tue, 14 Feb 2023 17:27:52 +0000
Message-ID: <216343.rc1106135049@nixpkgs.nixlore.dev>
In-Reply-To: <216343.patch.6e6610edd48f@nixpkgs.nixlore.dev>
References: <216343@nixpkgs.nixlore.dev> <216343.patch.6e6610edd48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216343#discussion_r1106135049
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
> @@ -6,6 +6,14 @@
> [...]
>  
>  let
> +  # FIXME: backport a patch in `file` that seemingly only affects this package
> +  # Revert when fix to main package makes it through staging.
> +  # Original commit: https://github.com/file/file/commit/1dd21dd360472d7b830825df8e40a06cdc1cbbcf.patch
> +  # Hacked up to apply to stable release.
> +  file' = file.overrideAttrs(old: {
> +    patches = (old.patches or []) ++ [ ./file-regression-fix.patch ];

We could `fetchurl` this patch from Gentoo: https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-apps/file/files/file-5.44-decompress-empty.patch?h=dfc57da515a2aaf085bea68267cc727f1bfaa691
