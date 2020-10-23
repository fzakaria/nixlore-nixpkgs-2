From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 19:40:56 +0000
Message-ID: <93725.rc511115908@nixpkgs.nixlore.dev>
In-Reply-To: <93725.rc510572873@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.rc510572873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r511115908
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -78,12 +101,40 @@ stdenv.mkDerivation rec {
> [...]
> +  ++ stdenv.lib.optional ofonoSupport "-Dbluez5-backend-ofono=true";
>  
>    FONTCONFIG_FILE = fontsConf; # Fontconfig error: Cannot load default config file
>  
>    doCheck = true;
>  
> +  preFixup = ''
> +    # The rpaths mistakenly points to libpulseaudio instead

Fixed
