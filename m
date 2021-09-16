From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Thu, 16 Sep 2021 18:12:23 +0000
Message-ID: <137512.rc710361504@nixpkgs.nixlore.dev>
In-Reply-To: <137512.r756624847@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev> <137512.r756624847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#discussion_r710361504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -975,6 +975,8 @@ with pkgs;
>    kitty = callPackage ../applications/terminal-emulators/kitty {
>      harfbuzz = harfbuzz.override { withCoreText = stdenv.isDarwin; };
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
> +  } // lib.optionalAttrs (builtins.hasAttr "UserNotifications" darwin.apple_sdk.frameworks) {
> +    inherit (darwin.apple_sdk.frameworks) UserNotifications;

```suggestion
```
