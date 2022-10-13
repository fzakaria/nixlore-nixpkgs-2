From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Thu, 13 Oct 2022 19:59:49 +0000
Message-ID: <194479.rc995068643@nixpkgs.nixlore.dev>
In-Reply-To: <194479.rc995055095@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev> <194479.rc995055095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#discussion_r995068643
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchzip {
> +    url = "https://dl.google.com/widevine-cdm/${version}-linux-x64.zip";
> +    sha256 = "sha256-f2kAkP+s3fB+krEZsiujEoI4oznkzSyaIB/CRJZWlXE=";
> +    stripRoot = false;
> +  };
> +
> +  installPhase = ''
> +    install -vD libwidevinecdm.so $out/libwidevinecdm.so

Thank you for pointing that out. Yes I did test it and both Spotify and Prime Video worked on an Archlinux based install (without the AUR package `qt5-webengine-widevine` obviously) and a NixOS install, so I am pretty confident that it is not required.
