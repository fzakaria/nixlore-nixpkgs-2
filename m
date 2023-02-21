From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME updates
Date: Tue, 21 Feb 2023 01:14:38 +0000
Message-ID: <217068.rc1112439161@nixpkgs.nixlore.dev>
In-Reply-To: <217068.patch.602cb132de41@nixpkgs.nixlore.dev>
References: <217068@nixpkgs.nixlore.dev> <217068.patch.602cb132de41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217068#discussion_r1112439161
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
> @@ -65,6 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://gitlab.gnome.org/GNOME/mutter/-/commit/285a5a4d54ca83b136b787ce5ebf1d774f9499d5.patch";
>        sha256 = "/npUE3idMSTVlFptsDpZmGWjZ/d2gqruVlJKq4eF4xU=";
>      })
> +
> +    # Fix focus regression.

Unfortunately looks like there is more than one "focus regression": https://gitlab.gnome.org/GNOME/mutter/-/issues/2626. Can someone (specifically ibus + GNOME xorg users) try this PR and decide how bad the issue is? I wonder if I should revert the series of "Do not update focus" commits or even revert the whole mutter bump.

Otherwise I might just watch for upstream fixes since **I** am not affected.
