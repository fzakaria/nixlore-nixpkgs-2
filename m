From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinegrow: init at 6.3
Date: Mon, 28 Feb 2022 12:24:55 +0000
Message-ID: <157304.rc815842528@nixpkgs.nixlore.dev>
In-Reply-To: <157304.patch.bee69bbc15aa@nixpkgs.nixlore.dev>
References: <157304@nixpkgs.nixlore.dev> <157304.patch.bee69bbc15aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157304#discussion_r815842528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    ln -s $out/opt/pinegrow/PinegrowLibrary $out/bin/Pinegrow
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +      export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
> +      wrapGApp "$out/opt/pinegrow/PinegrowLibrary" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
> +    '';

```suggestion
    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
    wrapGApp "$out/opt/pinegrow/PinegrowLibrary" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
  '';
```
