From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portaudio: only include alsa in linux builds
Date: Thu, 29 Feb 2024 09:16:20 +0000
Message-ID: <214474.rc1507254649@nixpkgs.nixlore.dev>
In-Reply-To: <214474.rc1503848599@nixpkgs.nixlore.dev>
References: <214474@nixpkgs.nixlore.dev> <214474.rc1503848599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214474#discussion_r1507254649
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -8,7 +8,8 @@
>  , AudioToolbox
>  , CoreAudio
>  , CoreServices
> -, Carbon }:
> +, Carbon
> +, withALSA ? stdenv.hostPlatform.isLinux && !stdenv.isDarwin }:

I think there should be `isWindows` predicates for any kind of platform.
