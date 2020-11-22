From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 10:59:15 +0000
Message-ID: <104553.rc528317951@nixpkgs.nixlore.dev>
In-Reply-To: <104553.rc528315786@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.rc528315786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528317951
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -49,8 +45,13 @@ in {
> [...]
> -        enable = mkEnableOption "PulseAudio emulation";
> +      pulse-server = {
> +        enable = mkEnableOption "Act as a PulseAudio server";
> +      };
> +
> +      bluetooth = {
> +        # TODO: add "-e bluez5" to 'exec pipewire-media-session' in pipewire.conf
> +        enable = mkEnableOption "Load bluez5 module";

Since upstream supports bluetooth I'd very much like to have the option to use it, I just have no idea how to do it.
