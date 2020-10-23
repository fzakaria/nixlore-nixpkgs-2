From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 19:39:23 +0000
Message-ID: <93725.rc511114620@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc510557469@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc510557469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r511114620
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -5,8 +5,18 @@ with lib;
> [...]
> +  jack-libs = pkgs.runCommand "jack-libs" {} ''
> +    mkdir -p "$out/lib"
> +    ln -s "${pkgs.pipewire.jack}/lib" "$out/lib/pipewire"
> +  '';
> +  pulse-libs = pkgs.runCommand "pulse-libs" {} ''
> +    mkdir -p "$out/lib"
> +    ln -s "${pkgs.pipewire.pulse}/lib" "$out/lib/pipewire"
> +  '';

There are two reasons I didn't do that. One is that I don't like the package output should depend on module internals. That seems like a potential backwards compatibility issue in the future. We probably want to change the module eventually to avoid using `LD_LIBRARY_PATH` once a way is setup (and the inevitable mass recompilation acceptable). The second is that currently the output can be used as an override on FHS and wrapper style packages, the exact ones that tend to cause problems with this setup. For example the following works:

  ```nix
  pkgs.tor-browser-bundle-bin.override { libpulseaudio = pkgs.pipewire.pulse; }
  ```

This is, of course, only valid when development information like headers aren't required.
