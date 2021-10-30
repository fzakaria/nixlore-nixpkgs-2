From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: 2.6.3 -> 2.6.2
Date: Sat, 30 Oct 2021 10:24:35 +0000
Message-ID: <141541.rc739636135@nixpkgs.nixlore.dev>
In-Reply-To: <141541.rc739634263@nixpkgs.nixlore.dev>
References: <141541@nixpkgs.nixlore.dev> <141541.rc739634263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141541#discussion_r739636135
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
> @@ -25,12 +26,16 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = let
>      ver_XdotY = lib.versions.majorMinor version;
>    in ''
>        make install LDCONFIG=true
> +      # guard against packaging of unstable versions: they
> +      # have a soname of hext (not current) release.
> +      echo "Checking expected library version to be ${version}"
> +      [ -f $out/lib/libyices.so.${version} ]

Won't have time to look into it more the next two days
