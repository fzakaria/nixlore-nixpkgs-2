From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove junk
Date: Mon, 21 Mar 2022 07:13:43 +0000
Message-ID: <165071.patch.8d62f7862e05@nixpkgs.nixlore.dev>
In-Reply-To: <165071@nixpkgs.nixlore.dev>
References: <165071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165071/commits/8d62f7862e0571d29dfa1e71c561f778126b92a9
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/airshipper/default.nix.orig | 84 --------------------------
 1 file changed, 84 deletions(-)
 delete mode 100644 pkgs/games/airshipper/default.nix.orig

diff --git a/pkgs/games/airshipper/default.nix.orig b/pkgs/games/airshipper/default.nix.orig
deleted file mode 100644
index 4474d09659e5..000000000000
--- a/pkgs/games/airshipper/default.nix.orig
+++ /dev/null
@@ -1,84 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitLab
-, fetchpatch
-, openssl
-, vulkan-loader
-, wayland
-, wayland-protocols
-, libxkbcommon
-, libX11
-, libXrandr
-, libXi
-, libXcursor
-, pkg-config
-, makeWrapper
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "airshipper";
-  version = "0.7.0";
-
-  src = fetchFromGitLab {
-    owner = "Veloren";
-    repo = "airshipper";
-    rev = "v${version}";
-    sha256 = "sha256-nOE9ZNHxLEAnMkuBSpxmeq3DxkRIlcoase6AxU+eFug=";
-  };
-
-  patches = [
-    # this *should* be merged in time for the release following 0.7.0
-    (fetchpatch {
-      url = "https://github.com/veloren/Airshipper/commit/97fc986ab4cbf59f2c764f647710f19db86031b4.patch";
-      hash = "sha256-Sg5et+yP6Z44wV/t9zqKLpg1C0cq6rV+3WrzAH4Za3U=";
-    })
-  ];
-
-  cargoSha256 = "sha256-s3seKVEhXyOVlt3a8cubzRWoB4SVQpdCmq12y0FpDUw=";
-
-  buildInputs = [
-    openssl
-    wayland
-    wayland-protocols
-    libxkbcommon
-    libX11
-    libXrandr
-    libXi
-    libXcursor
-  ];
-  nativeBuildInputs = [ pkg-config makeWrapper ];
-
-  postInstall = ''
-    mkdir -p "$out/share/applications" && mkdir -p "$out/share/icons"
-    cp "client/assets/net.veloren.airshipper.desktop" "$out/share/applications"
-    cp "client/assets/logo.ico" "$out/share/icons/net.veloren.airshipper.ico"
-  '';
-
-  postFixup =
-    let
-      libPath = lib.makeLibraryPath [
-        vulkan-loader
-        wayland
-        wayland-protocols
-        libxkbcommon
-        libX11
-        libXrandr
-        libXi
-        libXcursor
-      ];
-    in
-    ''
-      patchelf --set-rpath "${libPath}" "$out/bin/airshipper"
-    '';
-
-  doCheck = false;
-  cargoBuildFlags = [ "--package" "airshipper" ];
-  cargoTestFlags = [ "--package" "airshipper" ];
-
-  meta = with lib; {
-    description = "Provides automatic updates for the voxel RPG Veloren.";
-    homepage = "https://www.veloren.net";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ yusdacra ];
-  };
-}
