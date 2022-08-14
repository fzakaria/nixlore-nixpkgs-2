From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix screencast
Date: Sun, 14 Aug 2022 14:00:09 +0000
Message-ID: <186454.rc945294825@nixpkgs.nixlore.dev>
In-Reply-To: <186454.rc945263434@nixpkgs.nixlore.dev>
References: <186454@nixpkgs.nixlore.dev> <186454.rc945263434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186454#discussion_r945294825
X-GitHub-Login: fedeinthemix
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

The patch is from the WebRTC sub-project. To apply it in the 'chrome' tree I had to change the path from 'a/modules/...' to 'a/third_party/webrtc/modules/...'. I don't know how to automate this.
