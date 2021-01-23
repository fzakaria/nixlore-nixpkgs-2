From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Sat, 23 Jan 2021 22:05:23 +0000
Message-ID: <110582.rc563205037@nixpkgs.nixlore.dev>
In-Reply-To: <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev> <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#discussion_r563205037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -1,10 +1,35 @@
> [...]
> +, alsaLib
> +, gtk3
> +
> +, jackSupport ? true, libjack2
> +, pulseaudioSupport ? config.pulseaudio or true, libpulseaudio
> +, mp3Support ? true, lame
> +, ffmpegSupport ? true, ffmpeg
> +, vlcSupport ? true, vlc

Do we really need options to disable mp3, ffmpeg and vlc support? Such options are normally not tested regularly and easily bit rot over time.
