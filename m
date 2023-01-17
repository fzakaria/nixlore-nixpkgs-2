From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: unbreak on `x86_64-darwin` and fix build failure on all systems due to Bash update in `nixpkgs`
Date: Tue, 17 Jan 2023 01:56:06 +0000
Message-ID: <211135.rc1071672910@nixpkgs.nixlore.dev>
In-Reply-To: <211135.rc1071655847@nixpkgs.nixlore.dev>
References: <211135@nixpkgs.nixlore.dev> <211135.rc1071655847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211135#discussion_r1071672910
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2366,7 +2366,13 @@ with pkgs;
>  
>    kitty = darwin.apple_sdk_11_0.callPackage ../applications/terminal-emulators/kitty {
>      harfbuzz = harfbuzz.override { withCoreText = stdenv.isDarwin; };
> -    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel UniformTypeIdentifiers OpenGL UserNotifications;

@NickCao, huh, I didn't know that. I'm away from my computer until tomorrow, but I'll make that change then if this PR hasn't been merged by then. (I don't think this tweak should block merging the PR though, since I think it would be good to get this merged ASAP for the sake of Kitty users who can't currently update their `nixpkgs`.)
