From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Tue, 06 Dec 2022 11:50:18 +0000
Message-ID: <204642.rc1040872494@nixpkgs.nixlore.dev>
In-Reply-To: <204642.patch.6ea6e3ca2916@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev> <204642.patch.6ea6e3ca2916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#discussion_r1040872494
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -11,7 +13,8 @@ symlinkJoin {
>      wrapProgram $out/bin/fcitx5 \
>        --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
>        --suffix XDG_DATA_DIRS : "$out/share" \
> -      --suffix PATH : "$out/bin"
> +      --suffix PATH : "$out/bin" \
> +      --suffix LD_LIBRARY_PATH : ${makeLibraryPath [fcitx5-lua.lua]}

```suggestion
      --suffix LD_LIBRARY_PATH : ${makeLibraryPath (lib.flatten (map (x: x.passthru.extraLdLibraries) addons)) }
```

Or

```suggestion
      --suffix LD_LIBRARY_PATH : ${makeLibraryPath (lib.flatten (map (x: x.propogratedBuildInputs) addons)) }
```

You can do something like this which can work for other similar issues besides lua.
