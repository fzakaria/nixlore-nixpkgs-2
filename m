From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: Add support for Segger J-Link devices
Date: Tue, 12 Oct 2021 21:44:42 +0000
Message-ID: <140902.rc727526607@nixpkgs.nixlore.dev>
In-Reply-To: <140902.rc727465678@nixpkgs.nixlore.dev>
References: <140902@nixpkgs.nixlore.dev> <140902.rc727465678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140902#discussion_r727526607
X-GitHub-Login: felixsinger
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

I have no idea why this breaks aarch64. Commit 65fc119474bbe76492c9dd4ee3e217720ec7b4ea marked aarch64 as broken, commit f7e0ff0f3533778154a9c08fc5073bc2fc9947fe introduced this line. I added the issue which is referenced in the former.
