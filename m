From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulsion: init at 7.2
Date: Mon, 28 Dec 2020 23:01:14 +0000
Message-ID: <107831.rc549512373@nixpkgs.nixlore.dev>
In-Reply-To: <107831.rc549504490@nixpkgs.nixlore.dev>
References: <107831@nixpkgs.nixlore.dev> <107831.rc549504490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107831#discussion_r549512373
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emulsion/default.nix b/pkgs/applications/graphics/emulsion/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    runHook preInstall
> +    install -D $releaseDir/emulsion $out/bin/emulsion
> +  '' + (
> +    if !stdenv.isDarwin then ''
> +      patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/emulsion
> +    '' else ''
> +    ''
> +  ) + ''

@SuperSandro2000 Any idea what causes the above error?
Here's the full code I'm using:
```nix
{ stdenv
, lib
, fetchFromGitHub
, rustPlatform

, installShellFiles
, makeWrapper
, pkg-config
, python3

, libGL
, libX11
, libXcursor
, libXi
, libXrandr
, libXxf86vm
, libxcb
, libxkbcommon
, wayland
, xdg_utils

, AppKit
, CoreGraphics
, CoreServices
, Foundation
, OpenGL
}:
let
  rpathLibs = [
    libGL
    libX11
    libXcursor
    libXi
    libXrandr
    libXxf86vm
    libxcb
  ] ++ lib.optionals stdenv.isLinux [
    libxkbcommon
    wayland
  ];
in
rustPlatform.buildRustPackage rec {
  pname = "emulsion";
  version = "7.2";

  src = fetchFromGitHub {
    owner = "ArturKovacs";
    repo = pname;
    rev = "v${version}";
    sha256 = "1king04p5j4gsvprrfppwaxa5jn4ga4nc0v63wl6fvq2ngwnkg4g";
  };

  cargoSha256 = "19vb2q5w3063l7349p1b8q40n97a4hxdvc7h7qsx1iiwp75knbd0";

  nativeBuildInputs = [
    installShellFiles
    makeWrapper
    pkg-config
    python3
  ];

  buildInputs = rpathLibs ++ lib.optionals stdenv.isDarwin [
    AppKit
    CoreGraphics
    CoreServices
    Foundation
    OpenGL
                ];

  outputs = [ "out" ];

  installPhase = ''
    runHook preInstall
    install -D $releaseDir/emulsion $out/bin/emulsion
  '' +
  if stdenv.lib.optional (!stdenv.isDarwin) then ''
      patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/emulsion
    ''
  + ''
    runHook postInstall
  '';

  dontPatchELF = true;

  meta = with lib; {
    description = "A fast and minimalistic image viewer";
    homepage = "https://arturkovacs.github.io/emulsion-website/";
    maintainers = [ maintainers.magnetophon ];
    platforms = platforms.unix;
    license = licenses.mit;
  };
}
```

And here's the line in all-packages:
```nix
  emulsion = callPackage ../applications/graphics/emulsion {
    inherit (darwin.apple_sdk.frameworks) AppKit CoreGraphics CoreServices Foundation OpenGL;
  };
```
