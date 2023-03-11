From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.3.14493
Date: Sat, 11 Mar 2023 09:12:40 +0000
Message-ID: <220541.rc1133057634@nixpkgs.nixlore.dev>
In-Reply-To: <220541.rc1132957285@nixpkgs.nixlore.dev>
References: <220541@nixpkgs.nixlore.dev> <220541.rc1132957285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220541#discussion_r1133057634
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  inherit src name appimage;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''
> +    mkdir -pv $out/share/applications
> +    mkdir -pv $out/share/icons
> +    cp -r ${appimageContents}/.DirIcon $out/share/icons/${name}.svg
> +    cp -r ${desktopItem}/share/applications/*  $out/share/applications/

`installDesktopItem` doesn't seem to exist. Based on what I saw in other derivations, I used `copyDesktopItems`. Is it what you meant?
