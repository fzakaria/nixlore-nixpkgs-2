From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove `inherit (darwin)` in all-packages.nix
Date: Thu, 29 Dec 2022 17:34:55 +0000
Message-ID: <207899.rc1059075024@nixpkgs.nixlore.dev>
In-Reply-To: <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
References: <207899@nixpkgs.nixlore.dev> <207899.patch.54b62afa7d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207899#discussion_r1059075024
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -1,31 +1,47 @@
> [...]
> +
> +, darwin
>  }:
>  
>  with python3Packages;
> +let
> +  inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
> +  harfbuzz_custom = harfbuzz.override { withCoreText = stdenv.isDarwin; };

not sure whether this is a good pattern, mostly from a readability/error avoidance standpoint (and wondering whether harfbuzz should set this by default?)
