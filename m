From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Mon, 14 Nov 2022 02:53:00 +0000
Message-ID: <200914.rc1021034394@nixpkgs.nixlore.dev>
In-Reply-To: <200914.rc1020824784@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev> <200914.rc1020824784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#discussion_r1021034394
X-GitHub-Login: AndersonTorres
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

Another good reason for a readable code :)
Indeed it is strange to read `mesonFeatureFlag` and put the feature **after** the flag...
