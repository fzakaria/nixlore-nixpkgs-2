From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: migrate to torch source builds; torchaudio: init at 0.13.0
Date: Thu, 15 Dec 2022 12:24:34 +0000
Message-ID: <203136.rc1049576874@nixpkgs.nixlore.dev>
In-Reply-To: <203136.patch.09ca781ac40b@nixpkgs.nixlore.dev>
References: <203136@nixpkgs.nixlore.dev> <203136.patch.09ca781ac40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203136#discussion_r1049576874
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    libvorbis
> +    libopus
> +    openfst
> +    opusfile
> +    opencore-amr
> +    pybind11
> +    torch
> +    sox

If you run `ninja || NIX_DEBUG=1 ninja -j1` than you might be able to get more verbose output from the compiler and binutils wrapper when linking libsox.so
