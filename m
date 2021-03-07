From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 14:48:04 +0000
Message-ID: <114881.rc589040849@nixpkgs.nixlore.dev>
In-Reply-To: <114881.patch.d508147edc60@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.patch.d508147edc60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r589040849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -58,15 +71,14 @@ stdenv.mkDerivation rec {
> [...]
> -    # Upstream report: https://xcas.univ-grenoble-alpes.fr/forum/viewtopic.php?f=4&t=2102#p10326
> -    echo > check/chk_fhan11
> +  preCheck = lib.optionalString (!enableGUI) ''
> +    # even with the nofltk patch, some changes in src/misc.cc (grep
> +    # for HAVE_LIBFLTK) made it so that giac behaves differently
> +    # when fltk is disabled. disable these tests for now.
> +    echo > check/chk_fhan2
> +    echo > check/chk_fhan9

```suggestion
    touch check/chk_fhan2
    touch check/chk_fhan9
```
