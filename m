From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20221220.0956.79e1207 -> 20230206.0
Date: Sun, 19 Feb 2023 04:05:49 +0000
Message-ID: <216456.rc1111145797@nixpkgs.nixlore.dev>
In-Reply-To: <216456.rc1111054658@nixpkgs.nixlore.dev>
References: <216456@nixpkgs.nixlore.dev> <216456.rc1111054658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216456#discussion_r1111145797
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
> @@ -78,11 +100,107 @@ rec {
> [...]
> +      secp256k1
> +      speex
> +      udev
> +      webrtc-audio-processing
> +      zlib
> +    ];
> +
> +    doCheck = false; # The tests fail to compile due to missing headers.

Good catch, thanks! It was an upstream issue due to the patched ffmpeg but now we use the original ffmpeg so the tests works now.
