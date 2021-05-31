From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacerts: Make updater script aware of the nss_latest attribute
Date: Mon, 31 May 2021 15:38:06 +0000
Message-ID: <124969.rc642568602@nixpkgs.nixlore.dev>
In-Reply-To: <124969.patch.4e318bcca19e@nixpkgs.nixlore.dev>
References: <124969@nixpkgs.nixlore.dev> <124969.patch.4e318bcca19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124969#discussion_r642568602
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/update.sh b/pkgs/data/misc/cacert/update.sh
> @@ -20,7 +28,7 @@ BASEDIR="$(dirname "$0")/../../../.."
>  
>  
>  CURRENT_PATH=$(nix-build --no-out-link -A cacert.out)
> -PATCHED_PATH=$(nix-build --no-out-link -E "with import $BASEDIR {}; (cacert.overrideAttrs (_: { inherit (nss) src version; })).out")
> +PATCHED_PATH=$(nix-build --no-out-link -E "with import $BASEDIR {}; let nss_pkg = pkgs.nss_latest or pkgs.nss; in (cacert.overrideAttrs (_: { inherit (nss_pkg) src version; })).out")

If this gets any longer, we might want to think about putting it in it's own file.
