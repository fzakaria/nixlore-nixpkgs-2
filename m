From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino7: init at 7.4.5
Date: Mon, 18 Sep 2023 21:15:55 +0000
Message-ID: <254627.rc1329292390@nixpkgs.nixlore.dev>
In-Reply-To: <254627.rc1322782225@nixpkgs.nixlore.dev>
References: <254627@nixpkgs.nixlore.dev> <254627.rc1322782225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254627#discussion_r1329292390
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

no, you can just leave it as is then
