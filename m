From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oculante: fix wayland
Date: Tue, 02 May 2023 22:51:06 +0000
Message-ID: <229532.rc1183116055@nixpkgs.nixlore.dev>
In-Reply-To: <229532.patch.b8d9c8a7efab@nixpkgs.nixlore.dev>
References: <229532@nixpkgs.nixlore.dev> <229532.patch.b8d9c8a7efab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229532#discussion_r1183116055
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -44,19 +46,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    wayland
>    ] ++ lib.optionals stdenv.isDarwin [
>      darwin.libobjc
>    ];
>  
>    postFixup = lib.optionalString stdenv.isLinux ''
> -    patchelf $out/bin/oculante --add-rpath ${lib.makeLibraryPath [ libGL ]}
> +    patchelf $out/bin/oculante --add-rpath ${lib.makeLibraryPath ([] ++ lib.optionals stdenv.isLinux [ libxkbcommon libX11 ])}

```suggestion
    patchelf $out/bin/oculante --add-rpath ${lib.makeLibraryPath [ libxkbcommon libX11 ]}
```
