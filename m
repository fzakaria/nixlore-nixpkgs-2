From: "emily-is-my-username" <emily-is-my-username@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx-redux: init at 0093bea292920f1d1c3eb7515026b4153fe2e926
Date: Mon, 01 Apr 2024 03:02:35 +0000
Message-ID: <227972.rc1545918205@nixpkgs.nixlore.dev>
In-Reply-To: <227972.patch.622c54da3bd7@nixpkgs.nixlore.dev>
References: <227972@nixpkgs.nixlore.dev> <227972.patch.622c54da3bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227972#discussion_r1545918205
X-GitHub-Login: emily-is-my-username
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcsx-redux/default.nix b/pkgs/applications/emulators/pcsx-redux/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      --replace 'libasound.so' '${alsa-lib}/lib/libasound.so'
> +    substituteInPlace third_party/miniaudio/miniaudio.h \
> +      --replace 'libpulse.so' '${libpulseaudio}/lib/libpulse.so'
> +    substituteInPlace third_party/miniaudio/extras/miniaudio_split/miniaudio.c \
> +      --replace 'libpulse.so' '${libpulseaudio}/lib/libpulse.so'
> +  '';
> +
> +  # Fails with -Wformat-security: https://github.com/grumpycoders/pcsx-redux/issues/1250

all the format-security errors got fixed (https://github.com/grumpycoders/pcsx-redux/pull/1309 and https://github.com/grumpycoders/pcsx-redux/pull/1632) and https://github.com/grumpycoders/pcsx-redux/pull/1635 should prevent new ones in the future
