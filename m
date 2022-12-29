From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove `inherit (darwin)` in all-packages.nix
Date: Thu, 29 Dec 2022 17:21:45 +0000
Message-ID: <207899.rc1059069498@nixpkgs.nixlore.dev>
In-Reply-To: <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
References: <207899@nixpkgs.nixlore.dev> <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207899#discussion_r1059069498
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/binocle/default.nix b/pkgs/applications/misc/binocle/default.nix
> @@ -3,17 +3,16 @@
> [...]
> +, darwin
> +, xorg
>  }:
>  
> +let
> +  inherit (darwin.apple_sdk.frameworks)
> +    AppKit CoreFoundation CoreGraphics CoreVideo Foundation Metal QuartzCore;
> +  inherit (xorg) libX11 libXcursor libXi libXrandr;

(this is a bit pedantic but also) unrelated change, as is the postInstall. both are good changes, but probably better to put into their own commit
