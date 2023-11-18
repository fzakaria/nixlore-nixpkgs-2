From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 18 Nov 2023 00:54:49 +0000
Message-ID: <247766.rc1398018361@nixpkgs.nixlore.dev>
In-Reply-To: <247766.rc1397789038@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.rc1397789038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1398018361
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -46,18 +50,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +    # Allow installing installed tests to a separate output.
> +    ./installed-tests-path.patch
> +
> +    # `XDG_DESKTOP_PORTAL_DIR` originally was used for upstream tests. But we are making use
> +    # of this in the NixOS module, this actually blocks any configs from being loaded since
> +    # configs are not expected to be placed in a portal implementation or even under the
> +    # `share/xdg-desktop-portal/portals/` path.

https://github.com/NixOS/nixpkgs/pull/268197 sounds good. I originally thought `XDG_DESKTOP_PORTAL_DIR` is used in hyprland upstream packaging but another look suggests it is [not even used](https://github.com/hyprwm/Hyprland/pull/3077/files#diff-2ce94560f72610491d57960707711937fae495ecb2c81a548125676928296220) anymore.
