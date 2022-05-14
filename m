From: "kira64xyz" <kira64xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.1.0
Date: Sat, 14 May 2022 21:41:39 +0000
Message-ID: <171694.rc873077517@nixpkgs.nixlore.dev>
In-Reply-To: <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
References: <171694@nixpkgs.nixlore.dev> <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171694#discussion_r873077517
X-GitHub-Login: kira64xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    pkg-config
> +    libsecret
> +    libgnome-keyring
> +    pcre
> +  ];
> +  nativeBuildInputs = [ wrapQtAppsHook ];
> +
> +  configurePhase = ''

Do you need to run this manually? You could be using `cmakeFlags` instead.
For example:
```nix
  cmakeFlags = [
    "-DYUZU_USE_BUNDLED_QT=OFF"
    "-DYUZU_USE_BUNDLED_FFMPEG=OFF"
    "-DYUZU_USE_BUNDLED_OPUS=OFF"
    "-DYUZU_USE_EXTERNAL_SDL2=OFF"

    "-DENABLE_QT_TRANSLATION=ON"
    "-DYUZU_USE_QT_WEB_ENGINE=ON"
    "-DUSE_DISCORD_PRESENCE=ON"
  ];
```
