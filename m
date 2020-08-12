From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 12 Aug 2020 17:38:35 +0000
Message-ID: <93725.rc469429431@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc469389874@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc469389874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r469429431
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -5,8 +5,18 @@ with lib;
> [...]
>  
> +  jack-libs = pkgs.runCommand "jack-libs" {} ''
> +    mkdir -p "$out/lib"
> +    ln -s "${pkgs.pipewire.lib}/lib/pipewire-0.3/jack" "$out/lib/pipewire"
> +  '';
> +  pulse-libs = pkgs.runCommand "pulse-libs" {} ''
> +    mkdir -p "$out/lib"
> +    ln -s "${pkgs.pipewire.lib}/lib/pipewire-0.3/pulse" "$out/lib/pipewire"

You're probably right. The old method of using `LD_LIBRARY_PATH` directly required it to be fully qualified but that isn't necessary anymore.
