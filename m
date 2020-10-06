From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] firefox: enable pipewire+webrtc for wayland users
Date: Tue, 06 Oct 2020 07:57:55 +0000
Message-ID: <99692.rc500077664@nixpkgs.nixlore.dev>
In-Reply-To: <99692.rc500011688@nixpkgs.nixlore.dev>
References: <99692@nixpkgs.nixlore.dev> <99692.rc500011688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99692#discussion_r500077664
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

Looking at the patch we should probably also patch at least one other library:
```
+    CXXFLAGS += [ "-I/usr/include/pipewire-0.3" ]
+    CXXFLAGS += [ "-I/usr/include/spa-0.2" ]
```
