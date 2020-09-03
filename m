From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-rtsp-server: fix pkgconfig includedir and libdir
Date: Thu, 03 Sep 2020 09:38:45 +0000
Message-ID: <97003.rc482846438@nixpkgs.nixlore.dev>
In-Reply-To: <97003.rc482832492@nixpkgs.nixlore.dev>
References: <97003@nixpkgs.nixlore.dev> <97003.rc482832492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97003#discussion_r482846438
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> +  # To use split outputs, we need this so double prefix won't be used in the
> +  # pkg-config files

I didn't submit _my_ patch upstream, if that's what you meant. But I did move the comment right above the patch and I mentioned that 1 year old merge request that upstream haven't merged.

I got the impression that we don't suggest upstream such fixes for gst's plugins, as nearly every gst derivation has a `./fix-pkgconfig-includedir.patch` patch and non mention an upstream url for this patch.
