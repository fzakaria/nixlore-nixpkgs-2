From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sickgear:_0.24.15_=E2=86=92_0.25.11?=
Date: Thu, 14 Oct 2021 22:36:52 +0000
Message-ID: <141654.rc729388876@nixpkgs.nixlore.dev>
In-Reply-To: <141654.patch.40317fe7a5f1@nixpkgs.nixlore.dev>
References: <141654@nixpkgs.nixlore.dev> <141654.patch.40317fe7a5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141654#discussion_r729388876
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sickbeard/sickgear.nix b/pkgs/servers/sickbeard/sickgear.nix
> @@ -19,11 +19,15 @@ in stdenv.mkDerivation rec {
> [...]
> +  postPatch = ''
> +    substituteInPlace sickgear.py --replace "/usr/bin/env python2" "/usr/bin/env python"
> +  '';
> +
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp -R {autoProcessTV,gui,lib,sickbeard,sickgear.py,SickBeard.py} $out/
> +    cp -R {autoProcessTV,gui,lib,sickbeard,sickgear.py} $out/

these files should be moved to $out/opt/sickgear
