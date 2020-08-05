From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Wed, 05 Aug 2020 08:25:14 +0000
Message-ID: <93725.rc465559334@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.57510bf522c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r465559334
X-GitHub-Login: jtojnar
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

Would it make sense to add the paths to `passthru` inside pipewire so that we could add tests ensuring the files exist like we did [in fwupd](https://github.com/NixOS/nixpkgs/blob/8e2b14aceb1d40c7e8b84c03a7c78955359872bb/pkgs/os-specific/linux/firmware/fwupd/default.nix#L279-L304)?

Full-fledged tests would be even better but that is even more work.
