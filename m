From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix missing timespec_get on darwin
Date: Sat, 20 Feb 2021 22:52:01 +0000
Message-ID: <113754.rc579719844@nixpkgs.nixlore.dev>
In-Reply-To: <113754.patch.5363f1714b63@nixpkgs.nixlore.dev>
References: <113754@nixpkgs.nixlore.dev> <113754.patch.5363f1714b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113754#discussion_r579719844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -65,6 +65,10 @@ stdenv.mkDerivation {
>        url = "https://gitlab.freedesktop.org/mesa/mesa/commit/aebbf819df6d1e.patch";
>        sha256 = "17248hyzg43d73c86p077m4lv1pkncaycr3l27hwv9k4ija9zl8q";
>      })
> +  ] ++ optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    # Fix aarch64-darwin build, remove when upstreaam supports it out of the box.
> +    # See: https://gitlab.freedesktop.org/mesa/mesa/-/issues/1020
> +    ./aarch64-darwin.patch

Can this be applied on all platforms? If so please remove the conditional.
