From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-quality: replace with mpvScripts.quality-menu v3.0.1
Date: Mon, 12 Dec 2022 11:05:33 +0000
Message-ID: <179743.rc1045687322@nixpkgs.nixlore.dev>
In-Reply-To: <179743.patch.48bdd30eb889@nixpkgs.nixlore.dev>
References: <179743@nixpkgs.nixlore.dev> <179743.patch.48bdd30eb889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179743#discussion_r1045687322
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28691,11 +28691,11 @@ with pkgs;
>      mpris = callPackage ../applications/video/mpv/scripts/mpris.nix {};
>      mpv-playlistmanager = callPackage ../applications/video/mpv/scripts/mpv-playlistmanager.nix {};
>      mpvacious = callPackage ../applications/video/mpv/scripts/mpvacious.nix {};
> +    quality-menu = callPackage ../applications/video/mpv/scripts/quality-menu.nix { };
>      simple-mpv-webui = callPackage ../applications/video/mpv/scripts/simple-mpv-webui.nix {};
>      sponsorblock = callPackage ../applications/video/mpv/scripts/sponsorblock.nix {};
>      thumbnail = callPackage ../applications/video/mpv/scripts/thumbnail.nix { };
>      vr-reversal = callPackage ../applications/video/mpv/scripts/vr-reversal.nix {};

```suggestion
    vr-reversal = callPackage ../applications/video/mpv/scripts/vr-reversal.nix {};
    youtube-quality = throw "youtube-quality is no longer maintained, use quality-menu instead"; # added 2022-12-12
```

Since we don't have a separate `pkgs/top-level/mpv-scripts.nix` and `pkgs/top-level/mpv-aliases.nix` now, I think it's fine to add the alias in `all-packages.nix`.
