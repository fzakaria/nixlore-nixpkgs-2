From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix missing timespec_get on darwin
Date: Sat, 20 Feb 2021 18:38:00 +0000
Message-ID: <113754.rc579692113@nixpkgs.nixlore.dev>
In-Reply-To: <113754.rc579638683@nixpkgs.nixlore.dev>
References: <113754@nixpkgs.nixlore.dev> <113754.rc579638683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113754#discussion_r579692113
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -65,6 +65,11 @@ stdenv.mkDerivation {
>        url = "https://gitlab.freedesktop.org/mesa/mesa/commit/aebbf819df6d1e.patch";
>        sha256 = "17248hyzg43d73c86p077m4lv1pkncaycr3l27hwv9k4ija9zl8q";
>      })
> +    # See: https://gitlab.freedesktop.org/mesa/mesa/-/issues/1020
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/XQuartz/XQuartz/master/src/mesa/mesa.patches/0004-Hack-to-address-build-failure-when-using-newer-macOS.patch";

Ok. AFAIK we prefer `fetchpatch` (https://nixos.org/manual/nixpkgs/unstable/#sec-patches, but IIRC not everyone agrees with that) and my link above should be stable but in this case adding the patch to Nixpkgs should be fine as the patch is small and we'd have to fetch it from a different repository (which the maintainers could theoretically delete or force-push to - shouldn't be a problem in this case though).
