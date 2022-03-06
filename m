From: "diogox" <diogox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Sun, 06 Mar 2022 20:34:39 +0000
Message-ID: <162947.c1060034357@nixpkgs.nixlore.dev>
In-Reply-To: <162947@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#issuecomment-1060034357
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ianmjones :wave: 

Sorry about the radio silence, I've not had much free time.

Thanks for spending some time on this, it would be great to have Wails working on NixOS!

After trying your derivation with `wails dev` I kept getting an error saying `pkg-config` was not in the PATH.

So I added a snippet from one of my derivation attempts to add `pkg-config` to the `wails` executable PATH.

Here's the outcome:

```
{ lib
, stdenv
, buildGoModule
, fetchFromGitHub
, pkg-config
, makeWrapper
, go
, gcc
, atk
, gtk3
, glib
, gdk-pixbuf
, cairo
, pango
, harfbuzz
, webkitgtk
, libsoup
, nodejs
, upx
, zlib
}:

buildGoModule rec {
  pname = "wails";
  version = "2.0.0-beta.33";

  src = fetchFromGitHub
    {
      owner = "wailsapp";
      repo = pname;
      rev = "v${version}";
      sha256 = "sha256-efxOL/FllToum0P4JyAJt0fbrznTFYh7czTWpZu3uk0=";
    } + "/v2";

  vendorSha256 = "sha256-NSlOdCXZR27mZpDuahgWCZM4gg9LcqPjpBYDe9XqilI=";

  proxyVendor = true;

  subPackages = [ "cmd/wails" ];

  # These packages are needed to build wails
  # and will also need to be used when building a wails app.
  nativeBuildInputs = [
    pkg-config
    makeWrapper
  ];

  # Wails apps are built with Go, so we need to be able to
  # add it in propagatedBuildInputs.
  allowGoReference = true;

  # Following packages are required when wails used as a builder.
  propagatedBuildInputs = [
    pkg-config
    go
    gcc
    gtk3
    webkitgtk
    nodejs
    upx
  ];

  ldflags = [
    "-s"
    "-w"
  ];

  # As Wails calls a compiler, certain libraries need to be made available.
  postFixup =
    let
      libPath = lib.makeLibraryPath [ gtk3 webkitgtk ];
      pkgConfigPath = lib.makeBinPath [ pkg-config ];
    in
    ''
    # Injects the needed dependencies into pkg-config
    makeWrapper "${pkgConfigPath}/pkg-config" "$out/lib/pkg-config" \
      --prefix PKG_CONFIG_PATH : "${
        lib.concatStringsSep ":" [
          "${gtk3.dev}/lib/pkgconfig"
          "${webkitgtk.dev}/lib/pkgconfig"
          "${pango.dev}/lib/pkgconfig"
          "${glib.dev}/lib/pkgconfig"
          "${harfbuzz.dev}/lib/pkgconfig"
          "${atk.dev}/lib/pkgconfig"
          "${cairo.dev}/lib/pkgconfig"
          "${gdk-pixbuf.dev}/lib/pkgconfig"
          "${libsoup.dev}/lib/pkgconfig"
          "${zlib.dev}/lib/pkgconfig"
        ]
      }" \
      --prefix LD_LIBRARY_PATH : "${
        lib.concatStringsSep ":" [
          "${gtk3.dev}/lib/pkgconfig"
          "${webkitgtk.dev}/lib/pkgconfig"
          "${pango.dev}/lib/pkgconfig"
          "${glib.dev}/lib/pkgconfig"
          "${harfbuzz.dev}/lib/pkgconfig"
          "${atk.dev}/lib/pkgconfig"
          "${cairo.dev}/lib/pkgconfig"
          "${gdk-pixbuf.dev}/lib/pkgconfig"
          "${libsoup.dev}/lib/pkgconfig"
          "${zlib.dev}/lib/pkgconfig"
        ]
      }"

      wrapProgram $out/bin/wails \
        --prefix LD_LIBRARY_PATH : ${libPath} \
        --prefix PATH : "$out/lib" \
        --set PKG_CONFIG_PATH "$PKG_CONFIG_PATH" \
        --set CGO_LDFLAGS "-L${lib.makeLibraryPath [ zlib ]}"
    '';

  doCheck = true;

  meta = with lib; {
    description = "Build applications using Go + HTML + CSS + JS";
    homepage = "https://wails.io";
    license = licenses.mit;
    maintainers = with maintainers; [ ianmjones ];
    platforms = platforms.all;
    broken = !stdenv.isLinux;
  };
}
```

This works for me :smile: 

I think your derivation may be working on your machine because you have `pkg-config` installed locally, perhaps?

EDIT: This updated derivation is pretty rough. It can probably be simplified, or done differently. But it should help :)
