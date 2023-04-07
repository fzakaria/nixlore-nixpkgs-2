From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Ipu6 continuation
Date: Fri, 07 Apr 2023 14:49:29 +0000
Message-ID: <225160.rc1160754282@nixpkgs.nixlore.dev>
In-Reply-To: <225160.patch.e3802695c8d5@nixpkgs.nixlore.dev>
References: <225160@nixpkgs.nixlore.dev> <225160.patch.e3802695c8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225160#discussion_r1160754282
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
> @@ -25,7 +25,8 @@
>  
>    gst-vaapi = callPackage ./vaapi { };
>  
> -  icamerasrc = callPackage ./icamerasrc { };
> +  icamerasrc-ipu6 = callPackage ./icamerasrc { };
> +  icamerasrc-ipu6ep = callPackage ./icamerasrc { ipu6-camera-hal = ipu6ep-camera-hal; };

```suggestion
  icamerasrc-ipu6ep = callPackage ./icamerasrc {
    ipu6-camera-hal = ipu6ep-camera-hal;
  };
```

Expand this for better legibility.
