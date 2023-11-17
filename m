From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Fri, 17 Nov 2023 19:39:40 +0000
Message-ID: <247766.rc1397789038@nixpkgs.nixlore.dev>
In-Reply-To: <247766.patch.e2ad581c952e@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.patch.e2ad581c952e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1397789038
X-GitHub-Login: jtojnar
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

I am starting to think we should just avoid the `XDG_DESKTOP_PORTAL_DIR` environment variable and go back to a custom one (as introduced in ec80c5e4c48df8264e5e230bb81eb55e045382dc). We do this with other test-specific environment variables like `GSETTINGS_SCHEMA_DIR`×`NIX_GSETTINGS_OVERRIDES_DIR` as well. We could even point then new variable to `/run/current-system/share/xdg-desktop-portal`, it is all global anyway.

This would allow us to get rid of `NIXOS_XDG_DESKTOP_PORTAL_CONFIG_DIR_OVERRIDE` and drop our custom joining.
