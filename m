From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 19.3 -> 19.4
Date: Fri, 11 Mar 2022 01:35:41 +0000
Message-ID: <163524.rc824317465@nixpkgs.nixlore.dev>
In-Reply-To: <163524.rc823258758@nixpkgs.nixlore.dev>
References: <163524@nixpkgs.nixlore.dev> <163524.rc823258758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163524#discussion_r824317465
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -38,24 +38,24 @@ assert usbSupport -> !udevSupport; # libusb-compat-0_1 won't be used if udev is
> [...]
>      pname = "kodi-ffmpeg";
> -    version = "4.3.2";
> +    version = "4.3.2"; # see https://github.com/xbmc/xbmc/blob/${kodiVersion}-${rel}/tools/depends/target/ffmpeg/FFMPEG-VERSION
>      src = fetchFromGitHub {
>        owner   = "xbmc";
>        repo    = "FFmpeg";
> -      rev     = "${version}-${rel}-${kodiVersion}";
> +      rev     = "${version}-${rel}-19.2";

If version had said `version = "4.3.2-${kodiVersion}";` it would have failed when trying to fetch.
