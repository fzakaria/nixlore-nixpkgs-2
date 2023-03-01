From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pygame: fix build by pinning SDL2 to 2.24.2
Date: Wed, 01 Mar 2023 10:50:32 +0000
Message-ID: <218824.rc1121514332@nixpkgs.nixlore.dev>
In-Reply-To: <218824.rc1121506458@nixpkgs.nixlore.dev>
References: <218824@nixpkgs.nixlore.dev> <218824.rc1121506458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218824#discussion_r1121514332
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23207,6 +23207,8 @@ with pkgs;
>    SDL2 = callPackage ../development/libraries/SDL2 {
>      inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
>    };
> +  # SDL2_2_24 pinned for pygame
> +  SDL2_2_24 = callPackage ../development/libraries/SDL2/2_24.nix { };

I don't think this is a case that is helpful in keeping hidden. Because SDL2 is used by several thousands of packages. The likely hood of one application not playing nice with latest version is high.
