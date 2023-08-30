From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 30 Aug 2023 00:03:40 +0000
Message-ID: <247256.rc1309464153@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.44ae5fe2113c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1309464153
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -103,9 +107,29 @@ in
> [...]
> +    ({config, pkgs, lib, ...}: lib.mkIf cfg.enableAudio {
> +      environment.systemPackages = [ pkgs.pulseaudio-module-xrdp ];  # needed for autostart
> +
> +      hardware.pulseaudio.extraModules = [ pkgs.pulseaudio-module-xrdp ];
> +
> +      warnings = lib.optional (!config.hardware.pulseaudio.enable) "xrdp: pulseaudio is not enabled, sessions will have no audio";
> +    })
> +  ];

use `mkMerge` instead of `imports`
example https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/ccache.nix
