From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 19:13:11 +0000
Message-ID: <247256.rc1289082376@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287538192@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287538192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1289082376
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, pkg-config
> +}:
> +
> +let
> +
> +  # this plugin requires some files from pulseaudio that are only available after configure phase
> +  # the purpose of this derivation is to get the nearest possible environment used in pulseaudio
> +  # and export this data

The configuration step is required, another build of pulseaudio don't.

config.h is generated in this phase and required for the plugin.
