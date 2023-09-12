From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino7: init at 7.4.5
Date: Tue, 12 Sep 2023 09:56:17 +0000
Message-ID: <254627.rc1322782225@nixpkgs.nixlore.dev>
In-Reply-To: <254627.patch.46d1609ad4f6@nixpkgs.nixlore.dev>
References: <254627@nixpkgs.nixlore.dev> <254627.patch.46d1609ad4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254627#discussion_r1322782225
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino7/default.nix b/pkgs/applications/networking/instant-messengers/chatterino7/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ qtbase qtsvg qtmultimedia qtimageformats qttools boost openssl libsecret ];
> +
> +  postInstall = lib.optionalString stdenv.isDarwin ''
> +    mkdir -p "$out/Applications"
> +    mv bin/chatterino.app "$out/Applications/"
> +  '' + ''
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    cp $src/resources/icon.png $out/share/icons/hicolor/256x256/apps/chatterino.png

Can you try this without `$src/` ? That should already be unpacked into the current directory and that makes working with nix-shell easier.
