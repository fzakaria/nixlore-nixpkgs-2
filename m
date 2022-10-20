From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grilo: add darwin support
Date: Thu, 20 Oct 2022 02:58:53 +0000
Message-ID: <196850.rc1000096868@nixpkgs.nixlore.dev>
In-Reply-To: <196850.patch.bd2baae6d1a5@nixpkgs.nixlore.dev>
References: <196850@nixpkgs.nixlore.dev> <196850.patch.bd2baae6d1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196850#discussion_r1000096868
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grilo/default.nix b/pkgs/development/libraries/grilo/default.nix
> @@ -34,6 +34,11 @@ stdenv.mkDerivation rec {
>      sha256 = "81Ks9zZlZpk0JwY2/t5mtS2mgB/iD2OMQEirJnhXey0=";
>    };
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace src/meson.build \

Could you please upstream this, see e.g. https://gitlab.gnome.org/GNOME/babl/-/merge_requests/26
