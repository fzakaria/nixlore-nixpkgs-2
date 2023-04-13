From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: init at 12.0.4
Date: Thu, 13 Apr 2023 10:13:14 +0000
Message-ID: <225322.rc1165316934@nixpkgs.nixlore.dev>
In-Reply-To: <225322.rc1164804765@nixpkgs.nixlore.dev>
References: <225322@nixpkgs.nixlore.dev> <225322.rc1164804765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225322#discussion_r1165316934
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -0,0 +1,224 @@
> [...]
> +, pulseaudioSupport ? mediaSupport
> +, libpulseaudio
> +, apulse
> +, alsa-lib
> +
> +# Media support (implies audio support)
> +, mediaSupport ? true
> +, ffmpeg

I don't think it's necessary. If the user wants to disable `audioSupport` & `pulseaudioSupport` but keep `mediaSupport` enabled that might actually be useful when a new media-related option is added later.
