From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: add darwin app bundle
Date: Thu, 10 Feb 2022 11:16:08 +0000
Message-ID: <152385.rc803566770@nixpkgs.nixlore.dev>
In-Reply-To: <152385.rc797298184@nixpkgs.nixlore.dev>
References: <152385@nixpkgs.nixlore.dev> <152385.rc797298184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152385#discussion_r803566770
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -8,29 +8,44 @@ mkDerivation rec {
> [...]
>      src = appimage;
>    };
>  
> -  nativeBuildInputs = [ autoPatchelfHook desktop-file-utils imagemagick ];
> -  buildInputs = [ libsodium libopus libGL alsa-lib ]
> -    ++ [ qtbase qtsvg qtmultimedia qtwebsockets qtimageformats ]
> -    ++ (with xorg; [ libX11 libXScrnSaver libXcursor xkeyboardconfig ]);
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [

Sure
