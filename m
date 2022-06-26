From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: init at 1.1.3
Date: Sun, 26 Jun 2022 13:28:43 +0000
Message-ID: <178896.rc906815633@nixpkgs.nixlore.dev>
In-Reply-To: <178896.rc906599972@nixpkgs.nixlore.dev>
References: <178896@nixpkgs.nixlore.dev> <178896.rc906599972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906815633
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    mkdir -p $out/{bin,share}
> +    mkdir -p $out/share/icons/hicolor/1024x1024/apps
> +    mkdir -p $out/share/applications
> +    cp 'LDtk ${version} installer.AppImage' $out/share/ldtk.AppImage
> +    echo "#!/bin/sh" > $out/bin/ldtk
> +    echo "${appimage-run}/bin/appimage-run $out/share/ldtk.AppImage" >> $out/bin/ldtk
> +    chmod +x $out/bin/ldtk $out/share/ldtk.AppImage
> +    cp src/ldtk.desktop $out/share/applications/ldtk.desktop

Should be fixed now.
