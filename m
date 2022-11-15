From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Tue, 15 Nov 2022 19:51:18 +0000
Message-ID: <200914.rc1023200520@nixpkgs.nixlore.dev>
In-Reply-To: <200914.rc1020824784@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev> <200914.rc1020824784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#discussion_r1023200520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -82,55 +83,49 @@ let
> [...]
> -    (lib.enableFeature sixelSupport    "sixel")
> -    (lib.enableFeature vaapiSupport    "vaapi")
> -    (lib.enableFeature waylandSupport  "wayland")
> -    (lib.enableFeature stdenv.isLinux  "dvbin")
> -  ] # Disable whilst Swift isn't supported
> -    ++ lib.optional (!swiftSupport) "--disable-macos-cocoa-cb";
> +  mesonFlags = let
> +    mesonFeatureFlag = b: opt: "-D${opt}=${if b then "enabled" else "disabled"}";

> Readable code saves a lot of cognitive load.

This is also really personal. For example I have a really hard time reading texts with 80 or less line length and understanding everything coherent. But you're right here Anderson.
