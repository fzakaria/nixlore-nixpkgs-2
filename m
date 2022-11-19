From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Sat, 19 Nov 2022 00:11:12 +0000
Message-ID: <201579.rc1026987518@nixpkgs.nixlore.dev>
In-Reply-To: <201579.patch.83f00afa2630@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.patch.83f00afa2630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1026987518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/asphyxia-core/default.nix b/pkgs/games/asphyxia-core/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  preFixup = let
> +    libPath = lib.makeLibraryPath [stdenv.cc.cc];
> +  in ''
> +    orig_size=$(stat --printf=%s $out/bin/asphyxia-core)
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/asphyxia-core
> +    patchelf --set-rpath ${libPath} $out/bin/asphyxia-core

```suggestion
  preFixup = ''
    orig_size=$(stat --printf=%s $out/bin/asphyxia-core)
    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/bin/asphyxia-core
    patchelf --set-rpath ${lib.makeLibraryPath [ stdenv.cc.cc ]} $out/bin/asphyxia-core
```
