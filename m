From: "JBetz" <JBetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portaudio: only include alsa in linux builds
Date: Thu, 29 Feb 2024 03:33:40 +0000
Message-ID: <214474.rc1506951341@nixpkgs.nixlore.dev>
In-Reply-To: <214474.rc1503848599@nixpkgs.nixlore.dev>
References: <214474@nixpkgs.nixlore.dev> <214474.rc1503848599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214474#discussion_r1506951341
X-GitHub-Login: JBetz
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

I don't know. I only tested cross-compiling on Linux for Windows, and it did work.

It's been a while since I've touched this, but it seems like it should be checking the target platform is not Windows, rather than checking that the host platform is Linux. Is that possible?
