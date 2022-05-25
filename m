From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: build from source and fix desktop shortcut
Date: Wed, 25 May 2022 07:32:52 +0000
Message-ID: <161052.rc881315978@nixpkgs.nixlore.dev>
In-Reply-To: <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev> <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052#discussion_r881315978
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,71 +1,86 @@
> [...]
> +  ];
> +
> +  cargoSha256 = "1pigmch0sy9ipsafd83b8q54xwqjxdaif363n1q8n46arq4v81j0";
> +
> +  cargoBuildFlags = [ "--features=ffmpeg-system" ];
> +  cargoTestFlags = [ "--features=ffmpeg-system" ];
>  
> -  postFixup = let

GST_PLUGIN_PATH is still required (https://github.com/H-M-H/Weylus/issues/155#issuecomment-1120149472). I've opened #174434 to re-add it on Linux.
