From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix screencast
Date: Mon, 15 Aug 2022 12:43:59 +0000
Message-ID: <186454.rc945685149@nixpkgs.nixlore.dev>
In-Reply-To: <186454.rc945263434@nixpkgs.nixlore.dev>
References: <186454@nixpkgs.nixlore.dev> <186454.rc945263434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186454#discussion_r945685149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -160,6 +160,11 @@ let
>        ./patches/no-build-timestamps.patch
>        # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags:
>        ./patches/widevine-79.patch
> +      # Fix WebRTP affecting screen sharing. These fixes were integrated into chromium 105
> +      # See https://webrtc-review.googlesource.com/c/src/+/267002
> +      ./patches/chromium-webrtc-fix.patch

We have extraPrefix for that https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchpatch/default.nix#L14
