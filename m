From: "Simon Goller" <neosam+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] natural-pong: init at 0.1.0
Date: Thu, 25 May 2023 16:08:56 +0000
Message-ID: <234019.patch.3cd00618e6bb@nixpkgs.nixlore.dev>
In-Reply-To: <234019@nixpkgs.nixlore.dev>
References: <234019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234019/commits/3cd00618e6bb1f243238d2b6b586e9c11d054138
X-GitHub-Login: neosam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/natural-pong/default.nix | 41 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/games/natural-pong/default.nix

diff --git a/pkgs/games/natural-pong/default.nix b/pkgs/games/natural-pong/default.nix
new file mode 100644
index 000000000000..0ceb0129e694
--- /dev/null
+++ b/pkgs/games/natural-pong/default.nix
@@ -0,0 +1,41 @@
+{ lib, udev, alsa-lib, vulkan-loader, xorg, libxkbcommon, wayland, pkg-config, makeWrapper, rustPlatform, fetchFromGitHub }:
+let
+  buildInputs = [
+    udev alsa-lib vulkan-loader
+    xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi
+    libxkbcommon wayland
+  ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+in rustPlatform.buildRustPackage {
+  pname = "natural-pong";
+  version = "0.1.0";
+  cargoHash = "sha256-jfeQjZrGyGXQ298naakiDpSlbl116ZKyi0RBkLnlwsA=";
+
+  buildInputs = buildInputs;
+  nativeBuildInputs = nativeBuildInputs;
+  LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;
+  src = fetchFromGitHub {
+    owner = "M0rious";
+    repo = "3d-pong";
+    rev = "3cbe82e080bf894622364a88322fc19b7b5fc447";
+    hash = "sha256-0gQO5PX9vVcsGf3z2ikWtCNtuC1b855bLXMsvJRU23o=";
+  };
+  postInstall = ''
+    mv $out/bin/pong $out/bin/natural-pong
+    wrapProgram $out/bin/natural-pong \
+      --set LD_LIBRARY_PATH $LD_LIBRARY_PATH \
+      --set CARGO_MANIFEST_DIR $out/share/pong
+    mkdir -p $out/share/pong
+    cp -r $src/assets $out/share/pong/
+  '';
+
+  meta = with lib; {
+    description = "A fresh looking pong game";
+    license = licenses.mit;
+    maintainers = [ maintainers.neosam ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4faf66e946a4..a1d439fc21cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37502,6 +37502,8 @@ with pkgs;
 
   meritous = callPackage ../games/meritous { };
 
+  natural-pong = callPackage ../games/natural-pong { };
+
   oh-my-git = callPackage ../games/oh-my-git { };
 
   opendune = callPackage ../games/opendune { };
