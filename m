From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Wed, 09 Mar 2022 01:03:54 +0000
Message-ID: <162947.rc822204121@nixpkgs.nixlore.dev>
In-Reply-To: <162947.patch.6e3286cc6365@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.patch.6e3286cc6365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r822204121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    in
> +    ''
> +      wrapProgram $out/bin/wails \
> +        --prefix PATH : ${binPath} \
> +        --prefix LD_LIBRARY_PATH : ${libPath} \
> +        --set PKG_CONFIG_PATH "$PKG_CONFIG_PATH" \
> +        --set CGO_LDFLAGS "-L${lib.makeLibraryPath [ zlib ]}"
> +    '';

```suggestion
  postFixup = ''
      wrapProgram $out/bin/wails \
        --prefix PATH : ${ib.makeBinPath [ pkg-config go gcc nodejs upx ]} \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 webkitgtk ]} \
        --set PKG_CONFIG_PATH "$PKG_CONFIG_PATH" \
        --set CGO_LDFLAGS "-L${lib.makeLibraryPath [ zlib ]}"
    '';
```
