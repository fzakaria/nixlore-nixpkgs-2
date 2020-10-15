From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Thu, 15 Oct 2020 08:05:15 +0000
Message-ID: <100450.rc505308833@nixpkgs.nixlore.dev>
In-Reply-To: <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
References: <100450@nixpkgs.nixlore.dev> <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450#discussion_r505308833
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -0,0 +1,35 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "@@source@@" "$src"
> +  '';
> +
> +  nativeBuildInputs = [ cmake ninja yasm ];
> +
> +  buildInputs = [ pkg-config libjpeg openssl libopus ffmpeg alsaLib libpulseaudio ];

`pkg-config` should likely go to `nativeBuildInputs`.
