From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cargo/hooks: allow hooks to be disabled
Date: Mon, 01 Mar 2021 05:51:30 +0000
Message-ID: <114716.rc584460650@nixpkgs.nixlore.dev>
In-Reply-To: <114716@nixpkgs.nixlore.dev>
References: <114716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114716#discussion_r584460650
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-tour/default.nix b/pkgs/desktops/gnome-3/core/gnome-tour/default.nix
> @@ -49,6 +49,7 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    # Don't use buildRustPackage phases, only use it for rust deps setup
> +  dontUseCargoBuild = true;

gnome-tour was already fixed in #114673 and the approach in that PR is better, these packages should just move away from `buildRustPackage` and use the hook.
