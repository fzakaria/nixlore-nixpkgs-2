From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Sat, 08 Oct 2022 16:24:41 +0000
Message-ID: <194937.rc990660608@nixpkgs.nixlore.dev>
In-Reply-To: <194937.patch.4836d085e453@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.patch.4836d085e453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990660608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26845,16 +26845,12 @@ with pkgs;
> [...]
> -    if stdenv.isDarwin then
> -      callPackage ../applications/audio/audacity {
> -        inherit (darwin.apple_sdk.frameworks) AppKit AudioToolbox AudioUnit Carbon Cocoa CoreAudio CoreAudioKit CoreServices;
> -        suil = suil-qt5;
> -      }
> -    else
> -      audacity-gtk2;
> +  audacity-gtk2 = callPackage ../applications/audio/audacity { wxGTK31 = wxGTK31-gtk2; };

While we are at it we might as well drop gtk2.
