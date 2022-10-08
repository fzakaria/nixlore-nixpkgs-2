From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.1.3 -> 3.2.1, add aarch64-darwin support
Date: Sat, 08 Oct 2022 17:47:52 +0000
Message-ID: <194937.rc990669358@nixpkgs.nixlore.dev>
In-Reply-To: <194937.rc990660608@nixpkgs.nixlore.dev>
References: <194937@nixpkgs.nixlore.dev> <194937.rc990660608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194937#discussion_r990669358
X-GitHub-Login: wegank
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

Done.
