From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Fri, 12 Nov 2021 14:25:53 +0000
Message-ID: <137512.rc748326999@nixpkgs.nixlore.dev>
In-Reply-To: <137512.rc743650826@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev> <137512.rc743650826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#discussion_r748326999
X-GitHub-Login: azuwis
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

In fact, I tried this first:

```
} // lib.optionalAttrs (builtins.hasAttr "UserNotifications" darwin.apple_sdk.frameworks) {
    UserNotifications = darwin.apple_sdk.frameworks.UserNotifications;
};
```

But it does not work, see https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-961899737 for log.


`pinentry` in pkgs/top-level/all-packages.nix has similar logic:
```
pinentry = libsForQt5.callPackage ../tools/security/pinentry {
  libcap = if stdenv.isDarwin then null else libcap;
};
```
