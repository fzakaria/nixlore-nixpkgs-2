From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: add wrapper
Date: Wed, 02 Nov 2022 07:52:37 +0000
Message-ID: <196885.rc1011328259@nixpkgs.nixlore.dev>
In-Reply-To: <196885.rc1009861996@nixpkgs.nixlore.dev>
References: <196885@nixpkgs.nixlore.dev> <196885.rc1009861996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196885#discussion_r1011328259
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -18,73 +18,91 @@ let
> [...]
> +      platforms = lib.platforms.all;
> +    };
>    };
> +in
> +if (conf == { }) then unwrapped else
> +stdenv.mkDerivation rec {
> +  pname = "${unwrapped.pname}-wrapped";
> +  inherit (unwrapped) version src meta;

Fixed with dontUnpack.
