From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 10 Jan 2023 20:24:21 +0000
Message-ID: <209638.rc1066289040@nixpkgs.nixlore.dev>
In-Reply-To: <209638.rc1066246805@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev> <209638.rc1066246805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#discussion_r1066289040
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-anthy.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "fcitx5-anthy";
> +  version = "5.0.13";
> +
> +  src = fetchurl {
> +    url = "https://download.fcitx-im.org/fcitx5/fcitx5-anthy/${pname}-${version}.tar.xz";
> +    sha256 = "EGpyYiNalm4En3Oa++hyOSPLhjbkVcDyZt3LqamfSOI=";

Yes, this hash is right, I don't think `fetchurl` cares whether you have the `sha256-` prefix or not? It built just fine on my system when using this derivation in my config. I'll add the prefix.
