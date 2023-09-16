From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] furnace: 0.6pre9 -> 0.6pre16
Date: Sat, 16 Sep 2023 17:10:50 +0000
Message-ID: <254979.rc1327985201@nixpkgs.nixlore.dev>
In-Reply-To: <254979.rc1327976450@nixpkgs.nixlore.dev>
References: <254979@nixpkgs.nixlore.dev> <254979.rc1327976450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254979#discussion_r1327985201
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -18,18 +18,22 @@
>  , libjack2
>  , withGUI ? true
>  , Cocoa
> +, portaudio
> +, alsa-lib
> +# Use GLES instead of GL
> +, withGLES ? stdenv.hostPlatform.isAarch

From personal experience with my own hardware, GLES support on ARM tends to be better than full GL support. Not sure what the situation is like on other drivers / SoCs / arches.
