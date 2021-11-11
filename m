From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauerbraten: add desktop-icon
Date: Thu, 11 Nov 2021 12:37:40 +0000
Message-ID: <145445.rc747464318@nixpkgs.nixlore.dev>
In-Reply-To: <145445.patch.fb7be3d99891@nixpkgs.nixlore.dev>
References: <145445@nixpkgs.nixlore.dev> <145445.patch.fb7be3d99891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145445#discussion_r747464318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sauerbraten/default.nix b/pkgs/games/sauerbraten/default.nix
> @@ -13,26 +21,47 @@ stdenv.mkDerivation rec {
> [...]
> -    cp -rv ../packages ../data $out/share/sauerbraten/
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/icon/ $out/share/sauerbraten $out/share/doc/sauerbraten
> +    cp -r "../docs/"* $out/share/doc/sauerbraten/
> +    cp sauer_client sauer_server $out/share/sauerbraten/
> +    cp -r ../packages ../data $out/share/sauerbraten/
> +    ln -s /share/sauerbraten/cube.png $out/share/icon/sauerbraten.png

We can't use absolute path starting from /
