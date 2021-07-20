From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Tue, 20 Jul 2021 15:41:05 +0000
Message-ID: <130105.rc673241074@nixpkgs.nixlore.dev>
In-Reply-To: <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r673241074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
> +        --prefix LD_LIBRARY_PATH : ${libPath}
> +
> +    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
> +
> +    ln -s $out/opt/${binaryName}/aether.png $out/share/icons/hicolor/512x512/apps/
> +    ln -s "${desktopItem}/share/applications" $out/share/

Use copyDesktopItems instead.
