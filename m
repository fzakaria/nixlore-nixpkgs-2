From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Fri, 12 Mar 2021 16:27:42 +0000
Message-ID: <115841.rc593300322@nixpkgs.nixlore.dev>
In-Reply-To: <115841.rc593111276@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.rc593111276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r593300322
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -24,7 +24,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ udev libuuid thin-provisioning-tools libaio ];
> +  buildInputs = [ libuuid thin-provisioning-tools libaio ]
> +                ++ lib.optional (!stdenv.hostPlatform.isMusl) [ udev ];

fixed.
