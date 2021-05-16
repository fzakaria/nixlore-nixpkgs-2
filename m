From: "ChrisOboe" <ChrisOboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 19.0 -> 19.1
Date: Sun, 16 May 2021 18:53:02 +0000
Message-ID: <122255.rc633125422@nixpkgs.nixlore.dev>
In-Reply-To: <122255.patch.3f499a9c6422@nixpkgs.nixlore.dev>
References: <122255@nixpkgs.nixlore.dev> <122255.patch.3f499a9c6422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122255#discussion_r633125422
X-GitHub-Login: ChrisOboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -38,15 +38,15 @@ assert usbSupport -> !udevSupport; # libusb-compat-0_1 won't be used if udev is
> [...]
>    rel = "Matrix";
>  
>    kodi_src = fetchFromGitHub {
>      owner  = "xbmc";
>      repo   = "xbmc";
> -    rev    = "${kodiVersion}-${rel}";
> -    sha256 = "097dg6a7v4ia85jx1pmlpwzdpqcqxlrmniqd005q73zvgj67zc2p";
> +    rev    = "v${kodiVersion}";

I get a 404 error with the url this generates (https://github.com/xbmc/xbmc/archive/v19.1.tar.gz) . With the rev before this change, the url would be https://github.com/xbmc/xbmc/archive/19.1-Matrix.tar.gz. This url works just fine.
