From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spice: fixes for meson upgrade
Date: Wed, 24 Nov 2021 16:01:43 +0000
Message-ID: <147267.rc756222177@nixpkgs.nixlore.dev>
In-Reply-To: <147267.patch.70e0c91716e9@nixpkgs.nixlore.dev>
References: <147267@nixpkgs.nixlore.dev> <147267.patch.70e0c91716e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147267#discussion_r756222177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice/default.nix b/pkgs/development/libraries/spice/default.nix
> @@ -24,6 +24,16 @@
> [...]
>  }:
>  
> +let
> +  # This file was mistakenly not included with the 0.15.0 release.
> +  # Should be fixed with the next release.
> +  # https://gitlab.freedesktop.org/spice/spice/-/issues/56
> +  doxygen_sh = fetchurl {
> +    url = "https://gitlab.freedesktop.org/spice/spice/-/raw/0.15/doxygen.sh";

0.15 is a branch name so potentially unstable, should be `v0.15.0`.
