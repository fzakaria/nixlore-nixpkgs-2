From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 02:19:23 +0000
Message-ID: <93725.rc510557469@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r510557469
X-GitHub-Login: jtojnar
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

Why not just have the meson flags include `/pipewire` and use the outputs directly?
