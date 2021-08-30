From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.33 -> 0.3.34
Date: Mon, 30 Aug 2021 17:25:51 +0000
Message-ID: <135819.rc698670386@nixpkgs.nixlore.dev>
In-Reply-To: <135819.patch.70de7b5b453f@nixpkgs.nixlore.dev>
References: <135819@nixpkgs.nixlore.dev> <135819.patch.70de7b5b453f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135819#discussion_r698670386
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -27,28 +27,37 @@
>  , callPackage
>  , nixosTests
>  , withMediaSession ? true
> -, gstreamerSupport ? true, gst_all_1 ? null
> -, ffmpegSupport ? true, ffmpeg ? null
> -, bluezSupport ? true, bluez ? null, sbc ? null, libfreeaptx ? null, ldacbt ? null, fdk_aac ? null
> +, gstreamerSupport ? true
> +, gst_all_1 ? null

Do we really need `? null` for all optional dependencies? 
They are available by `callPackage` and are lazy evaluated.
