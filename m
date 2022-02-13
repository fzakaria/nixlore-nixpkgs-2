From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino: 0.2.2 -> 0.3.0
Date: Sun, 13 Feb 2022 18:57:07 +0000
Message-ID: <159859.rc805400607@nixpkgs.nixlore.dev>
In-Reply-To: <159859.patch.64c2db945d29@nixpkgs.nixlore.dev>
References: <159859@nixpkgs.nixlore.dev> <159859.patch.64c2db945d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159859#discussion_r805400607
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -56,6 +57,13 @@ stdenv.mkDerivation rec {
> [...]
>      librsvg
> +    gspell
> +    srtp
> +    libnice
> +    gnutls
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good

I think you need `(gst-plugins-good.override { gtkSupport = true; })`, without it, dino won't be able to draw the window for the audio/video calls, at least in my testing.
