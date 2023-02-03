From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: macos support
Date: Fri, 03 Feb 2023 22:38:33 +0000
Message-ID: <214420.rc1096345498@nixpkgs.nixlore.dev>
In-Reply-To: <214420.patch.9b9a5b6d5fc6@nixpkgs.nixlore.dev>
References: <214420@nixpkgs.nixlore.dev> <214420.patch.9b9a5b6d5fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214420#discussion_r1096345498
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardview/default.nix b/pkgs/applications/science/electronics/openboardview/default.nix
> @@ -37,9 +44,12 @@ stdenv.mkDerivation rec {
> [...]
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 ]}
> +  postFixup = lib.optionalString stdenv.isDarwin ''
> +      mkdir -p "$out/Applications"
> +      mv "$out/openboardview.app" "$out/Applications/OpenBoardView.app"
> +  '' + lib.optionalString (!stdenv.isDarwin) ''
> +      wrapGApp "$out/bin/${pname}" \
> +        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 ]}
>    '';

```suggestion
  postFixup = lib.optionalString stdenv.isDarwin ''
    mkdir -p "$out/Applications"
    mv "$out/openboardview.app" "$out/Applications/OpenBoardView.app"
  '' + lib.optionalString (!stdenv.isDarwin) ''
    wrapGApp "$out/bin/${pname}" \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ gtk3 ]}
  '';
```

Opinionated, though.
