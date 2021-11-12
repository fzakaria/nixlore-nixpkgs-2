From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Fri, 12 Nov 2021 15:47:40 +0000
Message-ID: <137512.rc748392853@nixpkgs.nixlore.dev>
In-Reply-To: <137512.rc743650826@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev> <137512.rc743650826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#discussion_r748392853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1049,6 +1049,9 @@ with pkgs;
>    kitty = callPackage ../applications/terminal-emulators/kitty {
>      harfbuzz = harfbuzz.override { withCoreText = stdenv.isDarwin; };
>      inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
> +    UserNotifications = if (builtins.hasAttr "UserNotifications" darwin.apple_sdk.frameworks)
> +      then darwin.apple_sdk.frameworks.UserNotifications
> +      else null;

> pinentry in pkgs/top-level/all-packages.nix has similar logic:

I am going to change that right now because that is a really error prone coding style.
