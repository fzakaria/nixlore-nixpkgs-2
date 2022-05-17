From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: rename to citra-nightly, init citra-canary
Date: Tue, 17 May 2022 22:58:32 +0000
Message-ID: <173433.rc875329800@nixpkgs.nixlore.dev>
In-Reply-To: <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
References: <173433@nixpkgs.nixlore.dev> <173433.patch.4dd8c9218ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173433#discussion_r875329800
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/citra/generic.nix b/pkgs/applications/emulators/citra/generic.nix
> @@ -0,0 +1,119 @@
> [...]
> +    "-Wno-dev"
> +    "-DUSE_DISCORD_PRESENCE=${if discordSupport then "ON" else "OFF"}"
> +    "-DENABLE_WEB_SERVICE=${if onlineSupport then "ON" else "OFF"}"
> +    (if fdkSupport then "-DENABLE_FDK=ON" else "-DENABLE_FFMPEG_AUDIO_DECODER=ON")
> +  ];
> +
> +  nativeBuildInputs = [
> +    catch2

I think `catch2` should be in `buildInputs` instead
