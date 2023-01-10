From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 10 Jan 2023 20:44:14 +0000
Message-ID: <209638.rc1066311409@nixpkgs.nixlore.dev>
In-Reply-To: <209638.rc1066246805@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev> <209638.rc1066246805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#discussion_r1066311409
X-GitHub-Login: lilyinstarlight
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

Ah you specified `sha256 =` instead of `hash =`. I should have looked more closely :)

You can put bare, base64 hashes in `sha256` but it is best to leave the prefix so someone else who comes along isn't momentarily puzzled too
