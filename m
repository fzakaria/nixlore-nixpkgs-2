From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 13:03:47 +0000
Message-ID: <247256.rc1288450093@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287538192@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287538192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1288450093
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

> We could have a separate output for PulseAudio here, e.g.: `dev` for those cases.
> 
> Looks like a better alternative than the current one.

I tried that and it doesn't work. It needs both the sources and config.h so I did that override to generate the most precise config.h without having to compile pulseaudio fully. Otherwise it doesn't work or may have issues when the pulseaudio derivation is modified.
