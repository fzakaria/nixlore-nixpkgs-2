From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Build and install manpage
Date: Wed, 09 Jun 2021 13:22:40 +0000
Message-ID: <126275.rc648296193@nixpkgs.nixlore.dev>
In-Reply-To: <126275.patch.2a8bb1ad60c3@nixpkgs.nixlore.dev>
References: <126275@nixpkgs.nixlore.dev> <126275.patch.2a8bb1ad60c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126275#discussion_r648296193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -18,6 +18,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0ax4kqnh7kd3z120ypgp73qy1knz47l6qxsqzrfkd97mh5cdky71";
>    };
>  
> +  # Meson build doesn't build and install manpage. Only Makefile can.
> +  # Build manpage from source directory. Here we're inside the ./build subdirectory
> +  postInstall = ''
> +    make flashrom.8 -C ..
> +    install -D -m 0644 ../flashrom.8 $out/share/man/man8/flashrom.8

Please use installManPage.
