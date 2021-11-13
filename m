From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Sat, 13 Nov 2021 20:12:25 +0000
Message-ID: <137512.rc748761276@nixpkgs.nixlore.dev>
In-Reply-To: <137512.patch.981685745887@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev> <137512.patch.981685745887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#discussion_r748761276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -36,15 +31,17 @@ buildPythonApplication rec {
> [...]
> -    Kernel
> -    OpenGL
> +    darwin.apple_sdk.frameworks.Cocoa
> +    darwin.apple_sdk.frameworks.CoreGraphics
> +    darwin.apple_sdk.frameworks.Foundation
> +    darwin.apple_sdk.frameworks.IOKit
> +    darwin.apple_sdk.frameworks.Kernel
> +    darwin.apple_sdk.frameworks.OpenGL

Please revert this. I am not sure how to properly handle the UserNotifications framework but this is also not the solution. Maybe we should just wait until the SDK is bumped.
