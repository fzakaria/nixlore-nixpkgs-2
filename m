From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Thu, 15 Oct 2020 18:40:20 +0000
Message-ID: <100450.rc505761436@nixpkgs.nixlore.dev>
In-Reply-To: <100450.rc505308310@nixpkgs.nixlore.dev>
References: <100450@nixpkgs.nixlore.dev> <100450.rc505308310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450#discussion_r505761436
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ cmake ninja yasm ];
> +
> +  buildInputs = [ pkg-config libjpeg openssl libopus ffmpeg alsaLib libpulseaudio ];
> +
> +  postInstall = ''
> +    ln -s $src/src $out/include

@jtojnar 
> Could we copy them to $dev output?

This derivation itself is a static library. It can only be used for development.
I think there's no need to separate $out and $dev.
