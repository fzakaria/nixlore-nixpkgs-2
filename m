From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 18:51:09 +0000
Message-ID: <148257.rc762170052@nixpkgs.nixlore.dev>
In-Reply-To: <148257.patch.72957a2dc0c0@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.patch.72957a2dc0c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r762170052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -27,4 +27,22 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +* `pkgs.pipewire` has no longer the `ffmpegSupport` and `zeroconfSupport` options.
> +  Instead, respectively, override the `ffmpeg` or `avahi` input with `null` to
> +  disable such support.
> +
> +* `pkgs.webkitgtk` has no longer an `enableGeoLocation` option.
> +  You should replace all usages of
> +  `pkgs.webkitgtk.override { enableGeoLocation = false; }` with
> +  `pkgs.webkitgtk.override { geoclue2 = null; }`.

That should be reverted as it isn't an improvement of the code.
