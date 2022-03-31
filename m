From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-ffmpeg: init at 4.4.1-4, use as default for jellyfin
Date: Thu, 31 Mar 2022 22:45:51 +0000
Message-ID: <151617.rc840086158@nixpkgs.nixlore.dev>
In-Reply-To: <151617.rc838006531@nixpkgs.nixlore.dev>
References: <151617@nixpkgs.nixlore.dev> <151617.rc838006531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151617#discussion_r840086158
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3410,7 +3410,13 @@ with pkgs;
> [...]
> -  jellyfin = callPackage ../servers/jellyfin { };
> +  jellyfin = callPackage ../servers/jellyfin {
> +    ffmpeg = jellyfin-ffmpeg;
> +  };
> +
> +  jellyfin-ffmpeg = callPackage ../development/libraries/jellyfin-ffmpeg {
> +    ffmpeg = ffmpeg_4;
> +  };

I personally do have a use for `jellyfin-ffmpeg` as a standalone package at the moment. To work around https://github.com/NixOS/nixpkgs/issues/103218, I put it in `environment.systemPackages` so it has a stable path, and then put the path in Jellyfin's stateful settings.

However, to my understanding this has been fixed by https://github.com/jellyfin/jellyfin/pull/6544 and will end up in 10.8.0 (https://github.com/NixOS/nixpkgs/pull/144082) . But Jellyfin 10.8.0 may not make it to NixOS 22.05, as the stable release is still some time away.
