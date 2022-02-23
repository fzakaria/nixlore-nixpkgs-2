From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK31: 3.1.4 -> 3.1.5
Date: Wed, 23 Feb 2022 15:49:34 +0000
Message-ID: <157848.rc813038304@nixpkgs.nixlore.dev>
In-Reply-To: <157848.patch.4bcf0dcf8d5d@nixpkgs.nixlore.dev>
References: <157848@nixpkgs.nixlore.dev> <157848.patch.4bcf0dcf8d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157848#discussion_r813038304
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20544,34 +20544,17 @@ with pkgs;
> [...]
> -    withGtk2 = false;
> -    inherit (darwin.stubs) setfile;
> -    inherit (darwin.apple_sdk.frameworks) AGL Carbon Cocoa Kernel QTKit;
> -  };
> -
> -  wxmac = callPackage ../development/libraries/wxwidgets/3.0/mac.nix { };
> +  wxGTK31-gtk2 = wxGTK30.override { withGtk2 = true; };
> +  wxGTK31-gtk3 = wxGTK30.override { withGtk2 = false; };

Is this a typo that's meant to be `wxGTK31.override`? (I can open a separate MR, just trying to get kicad working)
