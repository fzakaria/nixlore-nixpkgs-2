From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pygame: fix build by pinning SDL2 to 2.24.2
Date: Fri, 03 Mar 2023 21:41:02 +0000
Message-ID: <218824.rc1125038923@nixpkgs.nixlore.dev>
In-Reply-To: <218824.rc1121506759@nixpkgs.nixlore.dev>
References: <218824@nixpkgs.nixlore.dev> <218824.rc1121506759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218824#discussion_r1125038923
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8123,6 +8123,7 @@ self: super: with self; {
>  
>    pygame = callPackage ../development/python-modules/pygame {
>      inherit (pkgs.darwin.apple_sdk.frameworks) AppKit;
> +    SDL2 = pkgs.SDL2_2_24;
>      SDL2_image = pkgs.SDL2_image_2_0_5;

SDL2_image is used both by `toppler` and `pygame`. So you are suggesting to duplicate the library and hide it?
