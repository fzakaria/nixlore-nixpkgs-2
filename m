From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 09 Aug 2023 10:06:53 +0000
Message-ID: <247256.rc1288256085@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287538192@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287538192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1288256085
X-GitHub-Login: thiagokokada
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

We could have a separate output for PulseAudio here, e.g.: `dev` for those cases.

Looks like a better alternative than the current one.
