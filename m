From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Sun, 25 Dec 2022 05:49:27 +0000
Message-ID: <207094.rc1056904144@nixpkgs.nixlore.dev>
In-Reply-To: <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev> <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#discussion_r1056904144
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -15,58 +13,40 @@ let
> [...]
>    src = fetchFromGitHub {
>      owner = "catppuccin";
>      repo = "cursors";
> -    rev = "3d3023606939471c45cff7b643bffc5d5d4ff29c";
> -    sha256 = "1z9cjxxsj3vrmhsw1k05b31zmncz1ksaswc4r1k3vd2mmpigq1nk";
> +    rev = "v${version}";
> +    sha256 = "sha256-pz14QY8OMPioQSlXhENPWrxg2rjJ6PrzsCi51e1AxIE=";
>    };

This currently fetches the SVGs twice, once in the ZIPs and once as the actual source files.

Can you use `sparseCheckout` to avoid this? It would be done as `sparseCheckout = [ "cursors" ]`.
