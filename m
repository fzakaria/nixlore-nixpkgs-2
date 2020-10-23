From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Fri, 23 Oct 2020 03:37:37 +0000
Message-ID: <93725.rc510575535@nixpkgs.nixlore.dev>
In-Reply-To: <93725.patch.4bca42a6ec4e@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev> <93725.patch.4bca42a6ec4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#discussion_r510575535
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -78,12 +101,40 @@ stdenv.mkDerivation rec {
> [...]
>  
>    doCheck = true;
>  
> +  preFixup = ''
> +    # The rpaths mistakenly points to libpulseaudio instead
> +    for file in "$pulse"/lib/*.so; do
> +      oldrpath="$(patchelf --print-rpath "$file")"
> +      patchelf --set-rpath "$pulse/lib:$oldrpath" "$file"

I opened https://gitlab.freedesktop.org/pipewire/pipewire/merge_requests/313, which will make this hack unnecessary.
