From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Thu, 24 Feb 2022 16:23:24 +0000
Message-ID: <161663.rc814050319@nixpkgs.nixlore.dev>
In-Reply-To: <161663.rc813939133@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.rc813939133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r814050319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -72,66 +49,63 @@ let
> [...]
> +      ++ lib.optional pulseSupport libpulseaudio
> +      ++ lib.optional pipewireSupport pipewire;
>  
>      configureFlags = [
> -      "CONFIG+=no-server"
> -    ];
> +      "-D server=OFF"
> +      "-D bundled-celt=ON"

Eh, can't wait for them to drop CELT altogether.
