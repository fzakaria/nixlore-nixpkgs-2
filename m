From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Wed, 23 Aug 2023 08:40:07 +0000
Message-ID: <242359.c1689534630@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1689534630
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the derivations and overlays I currently use as part of my NixOS configuration. The oneVPL repos are non-flake inputs to my configuration flake.

- The `oneVPL-intel-gpu` derivation you wrote seems pretty complete.
- I'd like to see the tests of `oneVPL` working, but I haven't managed to have those passing yet. You're derivation, doesn't currently include the `oneVPL` test suite. Could you have a look at my derivation below and see if you can get the tests to work?
- The change to `ffmpeg` is pretty simple.
  1. Add a new `withVPL` switch and the `onevpl` package to the derivation inputs.
  2. Assert that not both `withMfx` and `withVPL` are specified.
  3. Add `onevpl` to `buildInputs` if `withVPL` is `true`.
  4. Add `enableFeature "libvpl"` to `configureFlags` if `withVPL` is `true`.

The `withVPL` flag should probably become the new default as oneVPL can still dispatch to `intel-media-sdk`, so hopefully everything keeps working.

My `oneVPL-intel-gpu` derivation:
```nix
{
  lib,
  stdenv,
  cmake,
  pkg-config,
  gtest,
  libdrm,
  libva,
  self,
}:
stdenv.mkDerivation rec {
  pname = "onevpl-intel-gpu";
  version = "custom";
  src = self.inputs.onevpl-intel-gpu;

  nativeBuildInputs = [cmake pkg-config];
  buildInputs = [
    libdrm
    libva
  ];
  nativeCheckInputs = [gtest];

  cmakeFlags = [
    "-DBUILD_TESTS=${
      if doCheck
      then "ON"
      else "OFF"
    }"
    "-DUSE_SYSTEM_GTEST=ON"
  ];

  doCheck = true;

  meta = with lib; {
    description = "Intel oneVPL GPU Runtime";
    license = licenses.mit;
    platforms = ["x86_64-linux"];
  };
}
```
My `oneVPL` derivation:
```nix
{
  self,
  lib,
  stdenv,
  cmake,
  pkg-config,
  gtest,
  libdrm,
  libffi,
  libpciaccess,
  libva,
  libX11,
  libXau,
  libXdmcp,
  wayland,
  wayland-protocols,
  ...
}:
stdenv.mkDerivation rec {
  pname = "onevpl";
  version = "custom";
  src = self.inputs.onevpl;

  nativeBuildInputs = [cmake pkg-config];
  buildInputs = [
    libdrm
    libffi
    libpciaccess
    libva
    libX11
    libXau
    libXdmcp
    wayland
    wayland-protocols
  ];
  nativeCheckInputs = [gtest];

  cmakeFlags = [
    "-DBUILD_TESTS=${
      if doCheck
      then "ON"
      else "OFF"
    }"
    "-DUSE_SYSTEM_GTEST=ON"
    "-DINSTALL_EXAMPLE_CODE=OFF"
  ];

  doCheck = false;

  meta = with lib; {
    description = "Intel oneVPL GPU Runtime";
    license = licenses.mit;
    platforms = ["x86_64-linux"];
  };
}
```
My `jellyfin-ffmpeg` overlay:
```nix
final: prev: {
  jellyfin-ffmpeg = final.ffmpeg_6-full.overrideAttrs (finalAttrs: prevAttrs: {
    src = final.fetchFromGitHub {
      owner = "jellyfin";
      repo = "jellyfin-ffmpeg";
      rev = "v6.0-4";
      sha256 = "sha256-o0D/GWbSoy5onbYG29wTbpZ8z4sZ2s1WclGCXRMSekA=";
    };

    version = "custom";
    buildInputs = prevAttrs.buildInputs ++ [final.onevpl];
    configureFlags = (final.lib.lists.remove "--enable-libmfx" prevAttrs.configureFlags) ++ ["--enable-libvpl"];
  });
  jellyfin = prev.jellyfin.override {
    ffmpeg = final.jellyfin-ffmpeg;
  };
}
```
