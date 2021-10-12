From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: Add support for Segger J-Link devices
Date: Tue, 12 Oct 2021 20:16:00 +0000
Message-ID: <140902.rc727465678@nixpkgs.nixlore.dev>
In-Reply-To: <140902.patch.20785d5f4dad@nixpkgs.nixlore.dev>
References: <140902@nixpkgs.nixlore.dev> <140902.patch.20785d5f4dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140902#discussion_r727465678
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -19,29 +19,29 @@ stdenv.mkDerivation rec {
>      sha256 = "0ax4kqnh7kd3z120ypgp73qy1knz47l6qxsqzrfkd97mh5cdky71";
>    };
>  
> +  nativeBuildInputs = [ pkg-config installShellFiles ];
> +  buildInputs = [ libftdi1 libusb1 ]
> +    ++ lib.optional (!gcc9Stdenv.isAarch64) pciutils

maybe leave a comment why it is left out on aarch64
