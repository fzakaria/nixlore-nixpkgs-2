From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_zynaddsubfx:_3.0.5_=E2=86=92_3.0.6?=
Date: Sat, 13 Aug 2022 23:47:10 +0000
Message-ID: <185159.rc945209357@nixpkgs.nixlore.dev>
In-Reply-To: <185159.patch.1c395dbabe0b@nixpkgs.nixlore.dev>
References: <185159@nixpkgs.nixlore.dev> <185159.patch.1c395dbabe0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185159#discussion_r945209357
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
> @@ -123,8 +141,15 @@ in stdenv.mkDerivation rec {
> [...]
> +    platforms = platforms.all;
> +
> +    # On macOS:
> +    # - Tests don't compile (ld: unknown option: --no-as-needed)
> +    # - ZynAddSubFX LV2 & VST plugin fail to compile (not setup to use ObjC version of pugl)
> +    # - TTL generation crashes (`pointer being freed was not allocated`) for all VST plugins using AbstractFX
> +    # - Zest UI fails to start on pulg_setup: Could not open display, aborting.
> +    broken = stdenv.isDarwin;

I went down a huge rabbit hole trying to get this working on Darwin. Turns out that the Darwin build is completely broken upstream, it looks like the latest version they have released as a binary is 3.0.3r20.

There's a bunch of things I fixed already, but it's not all the way there yet, and definitely shouldn't block this update (it wasn't building on Darwin before this change anyway).
