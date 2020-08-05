From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 18:55:08 +0000
Message-ID: <93725.rc465935907@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc465559334@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc465559334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r465935907
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -25,17 +27,75 @@ in {
> [...]
>      systemd.user.sockets.pipewire.wantedBy = lib.mkIf cfg.socketActivation [ "sockets.target" ];
> -  };
>  
> +    sound.extraConfig = mkIf cfg.alsa.enable ''
> +      pcm_type.pipewire {
> +        libs.native = ${pkgs.pipewire.lib}/lib/alsa-lib/libasound_module_pcm_pipewire.so ;
> +        ${optionalString enable32BitAlsaPlugins
> +          "libs.32Bit = ${pkgs.pkgsi686Linux.pipewire.lib}/lib/alsa-lib/libasound_module_pcm_pipewire.so ;"}

Good idea, I just added some tests for this.
