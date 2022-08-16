From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix screencast
Date: Tue, 16 Aug 2022 09:48:14 +0000
Message-ID: <186454.rc946561766@nixpkgs.nixlore.dev>
In-Reply-To: <186454.rc946555409@nixpkgs.nixlore.dev>
References: <186454@nixpkgs.nixlore.dev> <186454.rc946555409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186454#discussion_r946561766
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -160,6 +160,22 @@ let
>        ./patches/no-build-timestamps.patch
>        # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
>        ./patches/widevine-79.patch
> +    ] ++ optionals (lib.versionOlder version "105") [

Currently 'chromium' is at 104.0.5112.79 and without the patches I can't share the screen. As far as I know these patches should be in 105 and above. We can drop them once the stable release is above 105.
