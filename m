From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cemu: init at 2.0-10
Date: Mon, 31 Oct 2022 06:53:22 +0000
Message-ID: <198590.rc1009079026@nixpkgs.nixlore.dev>
In-Reply-To: <198590.patch.ced4404934f2@nixpkgs.nixlore.dev>
References: <198590@nixpkgs.nixlore.dev> <198590.patch.ced4404934f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198590#discussion_r1009079026
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cemu/default.nix b/pkgs/applications/emulators/cemu/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    install -Dm644 ../src/resource/logo_icon.png $out/share/icons/hicolor/128x128/apps/info.cemu.Cemu.png
> +
> +    runHook postInstall
> +  '';
> +
> +  preFixup = let
> +    libs = [ vulkan-loader ] ++ cubeb.passthru.backendLibs;
> +    libPath = builtins.concatStringsSep ":" (map (l: "${l}/lib") libs);

```suggestion
    libPath = lib.makeLibraryPath libs;
```
