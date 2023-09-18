From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino7: init at 7.4.5
Date: Mon, 18 Sep 2023 18:57:41 +0000
Message-ID: <254627.rc1329158216@nixpkgs.nixlore.dev>
In-Reply-To: <254627.rc1322782225@nixpkgs.nixlore.dev>
References: <254627@nixpkgs.nixlore.dev> <254627.rc1322782225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254627#discussion_r1329158216
X-GitHub-Login: hauskens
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

Thanks for taking time on this @nagy , i put the PR to draft while i fix this up. I'm new to this, so I've spent some more time getting more familiar with the build process. Keep in mind this is based on [chatterino2 nix package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/chatterino2/default.nix)

As far as i can tell the current directory `$src/build` does not contain this file after build, so would it make sense to copy this file to the current directory during buildPhase and use that path during postInstall?

``` 
  buildPhase = ''
    mkdir -p "resources"
    cp $src/resources/icon.png ./resources/icon.png
  '';

  postInstall = lib.optionalString stdenv.isDarwin ''
    mkdir -p "$out/Applications"
    mv bin/chatterino.app "$out/Applications/"
  '' + ''
    mkdir -p $out/share/icons/hicolor/256x256/apps
    cp ./resources/icon.png $out/share/icons/hicolor/256x256/apps/chatterino.png
  '';
 ```
