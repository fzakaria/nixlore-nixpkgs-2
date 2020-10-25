From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signumone-ks: init at 3.1.2
Date: Sun, 25 Oct 2020 11:26:51 +0000
Message-ID: <101607.rc511583433@nixpkgs.nixlore.dev>
In-Reply-To: <101607.patch.b0ffc9ad7dc5@nixpkgs.nixlore.dev>
References: <101607@nixpkgs.nixlore.dev> <101607.patch.b0ffc9ad7dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101607#discussion_r511583433
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/signumone-ks/default.nix b/pkgs/applications/misc/signumone-ks/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  unpackPhase = ''
> +    dpkg-deb -x ${src} ./
> +  '';
> +
> +  installPhase = ''
> +    DESKTOP_PATH=$out/share/applications/signumone-ks.desktop
> +    LIB_DIR=$out/lib/signumone-ks

You should not have to deal with this. Try just putting `ffmpeg_2` into `buildInputs`.
