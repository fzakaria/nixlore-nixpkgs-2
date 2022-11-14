From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Mon, 14 Nov 2022 03:00:11 +0000
Message-ID: <200914.rc1021036744@nixpkgs.nixlore.dev>
In-Reply-To: <200914.patch.5883f9811c3f@nixpkgs.nixlore.dev>
References: <200914@nixpkgs.nixlore.dev> <200914.patch.5883f9811c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200914#discussion_r1021036744
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -75,62 +76,54 @@
> [...]
> +    (mesonFeatureFlag true            "manpage-build")
> +    (mesonFeatureFlag cddaSupport     "cdda")
> +    (mesonFeatureFlag dvbinSupport    "dvbin")
> +    (mesonFeatureFlag dvdnavSupport   "dvdnav")
> +    (mesonFeatureFlag openalSupport   "openal")
> +    (mesonFeatureFlag sdl2Support     "sdl2")
> +    # Disable whilst Swift isn't supported
> +    (mesonFeatureFlag swiftSupport    "macos-cocoa-cb")

Flip those

```suggestion
    (mesonFeatureFlag "libarchive" archiveSupport )
    (mesonFeatureFlag "manpage-build" true)
    (mesonFeatureFlag "cdda" cddaSupport)
    (mesonFeatureFlag "dvbin" dvbinSupport)
    (mesonFeatureFlag "dvdnav" dvdnavSupport)
    (mesonFeatureFlag "openal" openalSupport)
    (mesonFeatureFlag "sdl2" sdl2Support)
    # Disable whilst Swift isn't supported
    (mesonFeatureFlag "macos-cocoa-cb" swiftSupport)
```
