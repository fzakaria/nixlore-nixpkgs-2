From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: unbreak on `x86_64-darwin` and fix build failure on all systems due to Bash update in `nixpkgs`
Date: Tue, 17 Jan 2023 01:49:26 +0000
Message-ID: <211135.rc1071670862@nixpkgs.nixlore.dev>
In-Reply-To: <211135.rc1071655847@nixpkgs.nixlore.dev>
References: <211135@nixpkgs.nixlore.dev> <211135.rc1071655847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211135#discussion_r1071670862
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

@adamcstephens, the removed frameworks are dependencies of the remaining frameworks. (See https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix.)
