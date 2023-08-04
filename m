From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gupnp, gupnp_1_6: fix compilation
Date: Fri, 04 Aug 2023 18:59:20 +0000
Message-ID: <246931.rc1284748520@nixpkgs.nixlore.dev>
In-Reply-To: <246931.patch.aa6f3286bc72@nixpkgs.nixlore.dev>
References: <246931@nixpkgs.nixlore.dev> <246931.patch.aa6f3286bc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246931#discussion_r1284748520
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
> @@ -35,6 +35,13 @@ stdenv.mkDerivation rec {
>      # Bring .pc file in line with our patched pkg-config.
>      ./0001-pkg-config-Declare-header-dependencies-as-public.patch
>  
> +    # Unbreak build with Meson 1.2.0
> +    # https://gitlab.gnome.org/GNOME/gupnp/-/merge_requests/33
> +    (fetchpatch2 {
> +      url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/85c0244cfbf933d3e90d50ab68394c68d86f9ed5.patch";

```suggestion
      name = "meson-1.2-fix.patch";
      url = "https://gitlab.gnome.org/GNOME/gupnp/-/commit/85c0244cfbf933d3e90d50ab68394c68d86f9ed5.patch";
```
