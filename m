From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] firefox: enable pipewire+webrtc for wayland users
Date: Tue, 06 Oct 2020 08:51:39 +0000
Message-ID: <99692.rc500111794@nixpkgs.nixlore.dev>
In-Reply-To: <99692.rc500011688@nixpkgs.nixlore.dev>
References: <99692@nixpkgs.nixlore.dev> <99692.rc500011688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99692#discussion_r500111794
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -137,6 +142,11 @@ stdenv.mkDerivation ({
>  
>    postPatch = ''
>      rm -rf obj-x86_64-pc-linux-gnu
> +
> +    # needed for enabling webrtc+pipewire
> +    substituteInPlace \
> +      media/webrtc/trunk/webrtc/modules/desktop_capture/desktop_capture_generic_gn/moz.build \
> +      --replace /usr/include ${pipewire.dev}/include

Ok, these two both come from `pipewire` to this patching is actually correct.
