From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Sat, 23 Jan 2021 12:06:55 +0000
Message-ID: <110582.rc563144906@nixpkgs.nixlore.dev>
In-Reply-To: <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev> <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#discussion_r563144906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -1,10 +1,43 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +assert jackSupport -> libjack2 != null;
> +assert pulseaudioSupport -> libpulseaudio != null;
> +assert mp3Support -> lame != null;
> +assert ffmpegSupport -> ffmpeg != null;
> +assert vlcSupport -> vlc != null;

```suggestion
```

Not required.
