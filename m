From: "mokrinsky" <mokrinsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: fix darwin build
Date: Sun, 21 May 2023 13:45:13 +0000
Message-ID: <233136.rc1199769770@nixpkgs.nixlore.dev>
In-Reply-To: <233136.rc1199768397@nixpkgs.nixlore.dev>
References: <233136@nixpkgs.nixlore.dev> <233136.rc1199768397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233136#discussion_r1199769770
X-GitHub-Login: mokrinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -81,11 +82,14 @@ rustPlatform.buildRustPackage rec {
> [...]
>      libiconv
> +    System
>      UserNotifications
>    ];
>  
>    buildFeatures = [ "distro-defaults" ];
>  
> +  env.NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-framework System";

No, it doesn't. I actually tried first without the line cause ld has `-lSystem` flag passed so it *should've worked*, but didn't work for me.
