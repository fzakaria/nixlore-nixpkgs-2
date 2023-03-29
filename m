From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu-rs: fix issue 222351 and bump to 5.5.2
Date: Wed, 29 Mar 2023 13:40:19 +0000
Message-ID: <223667.rc1151962152@nixpkgs.nixlore.dev>
In-Reply-To: <223667.rc1151305689@nixpkgs.nixlore.dev>
References: <223667@nixpkgs.nixlore.dev> <223667.rc1151305689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223667#discussion_r1151962152
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -51,21 +51,11 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    chmod +w "$NIX_BUILD_TOP/cargo-vendor-dir"
> -    mkdir -p "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite"
> -    cp -r --no-preserve=mod "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2/." "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite"
> -    unlink "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2"
> -    mv "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2-readwrite" "$NIX_BUILD_TOP/cargo-vendor-dir/xcb-0.8.2"
> -
> +    sed -i "56i\\\tcp src/man/src/stest.1 target/" makefile

Done in 5765305de256f6751a4299bf87899b67645fec5d
