From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: init at 1.1.3
Date: Fri, 24 Jun 2022 23:51:00 +0000
Message-ID: <178896.rc906564480@nixpkgs.nixlore.dev>
In-Reply-To: <178896.patch.cdecf66640f2@nixpkgs.nixlore.dev>
References: <178896@nixpkgs.nixlore.dev> <178896.patch.cdecf66640f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906564480
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +    mkdir -p $out/share/icons/hicolor/1024x1024/apps
> +    mkdir -p $out/share/applications
> +    cp 'LDtk ${version} installer.AppImage' $out/share/ldtk.AppImage
> +    echo "#!/bin/sh" > $out/bin/ldtk

Kinda nitpicky, but this would look cleaner with [`wrapProgram`](https://nixos.org/manual/nixpkgs/stable/#fun-wrapProgram).
