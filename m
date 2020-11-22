From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 10:43:12 +0000
Message-ID: <104553.rc528316076@nixpkgs.nixlore.dev>
In-Reply-To: <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.patch.aca97840da9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528316076
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -116,14 +109,14 @@ stdenv.mkDerivation rec {
> [...]
>    FONTCONFIG_FILE = fontsConf; # Fontconfig error: Cannot load default config file
>  
> -  doCheck = true;
> -
> -  # Pulseaudio asserts lead to dev references.
> -  # TODO This should be fixed in the pulseaudio sources instead.
> -  preFixup = ''
> -    remove-references-to -t ${libpulseaudio.dev} "$(readlink -f $pulse/lib/libpulse.so)"

Can we maybe even remove `libpulseaudio` as dependency then?
