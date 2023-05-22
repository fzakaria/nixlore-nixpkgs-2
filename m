From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] gst_all_1: fix cross
Date: Mon, 22 May 2023 17:53:46 +0000
Message-ID: <226958.rc1200844588@nixpkgs.nixlore.dev>
In-Reply-To: <226958.rc1200510416@nixpkgs.nixlore.dev>
References: <226958@nixpkgs.nixlore.dev> <226958.rc1200510416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226958#discussion_r1200844588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "dev" "out" ];
>  
> +  depsBuildBuild = [ pkg-config ];
> +
>    nativeBuildInputs = [ meson pkg-config ninja wayland-scanner ];
>  
>    buildInputs = [ libdrm ]

Actually this was some effort to share the libs but given that libva is very tiny and compiles in just a few seconds, I am going to declare this as not worth it and clean it up. I am the maintainer of it right now afterall.
