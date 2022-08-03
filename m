From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jumpy: rename from fishfight, 0.4.2 -> 0.4.3
Date: Wed, 03 Aug 2022 09:35:15 +0000
Message-ID: <184981.patch.c4ba4b2562a5@nixpkgs.nixlore.dev>
In-Reply-To: <184981@nixpkgs.nixlore.dev>
References: <184981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184981/commits/c4ba4b2562a58f0587145747e11be8b0bfed57ae
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fishfight/default.nix | 60 --------------------------------
 pkgs/games/jumpy/default.nix     | 60 ++++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix       |  1 +
 pkgs/top-level/all-packages.nix  |  2 +-
 4 files changed, 62 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/games/fishfight/default.nix
 create mode 100644 pkgs/games/jumpy/default.nix

diff --git a/pkgs/games/fishfight/default.nix b/pkgs/games/fishfight/default.nix
deleted file mode 100644
index 9e5bbde8cf72..000000000000
--- a/pkgs/games/fishfight/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, pkg-config
-, alsa-lib
-, libGL
-, libX11
-, libXi
-, udev
-, Cocoa
-, OpenGL
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "fishfight";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "fishfight";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-q1Hh4P/huoFuW/+Mb9yKUMKaky1RshGpjrObBHRCk+8=";
-  };
-
-  cargoSha256 = "sha256-PEGK95eXIHv2sxSwUU4345KtxDyRJn/+aEiJIDmkq6Y=";
-
-  nativeBuildInputs = lib.optionals stdenv.isLinux [
-    pkg-config
-  ];
-
-  buildInputs = lib.optionals stdenv.isLinux [
-    alsa-lib
-    libGL
-    libX11
-    libXi
-    udev
-  ] ++ lib.optionals stdenv.isDarwin [
-    Cocoa
-    OpenGL
-  ];
-
-  postPatch = ''
-    substituteInPlace src/main.rs \
-      --replace ./assets $out/share/assets \
-      --replace ./mods $out/share/mods
-  '';
-
-  postInstall = ''
-    mkdir $out/share
-    cp -r assets mods $out/share
-  '';
-
-  meta = with lib; {
-    description = "A tactical 2D shooter played by up to 4 players online or on a shared screen";
-    homepage = "https://fishfight.org/";
-    license = with licenses; [ mit /* or */ asl20 ];
-    maintainers = with maintainers; [ figsoda ];
-  };
-}
diff --git a/pkgs/games/jumpy/default.nix b/pkgs/games/jumpy/default.nix
new file mode 100644
index 000000000000..2afba817fc00
--- /dev/null
+++ b/pkgs/games/jumpy/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, pkg-config
+, alsa-lib
+, libGL
+, libX11
+, libXi
+, udev
+, Cocoa
+, OpenGL
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "jumpy";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "fishfolks";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-01zhiQi6v/8ZajsdBU+4hKUCj+PRJ/vUHluOIzy/Gi8=";
+  };
+
+  cargoSha256 = "sha256-AXaGuRqSFiq+Uiy+UaqPdPVyDhCogC64KZZ0Ah1Yo7A=";
+
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    alsa-lib
+    libGL
+    libX11
+    libXi
+    udev
+  ] ++ lib.optionals stdenv.isDarwin [
+    Cocoa
+    OpenGL
+  ];
+
+  postPatch = ''
+    substituteInPlace src/main.rs \
+      --replace ./assets $out/share/assets \
+      --replace ./mods $out/share/mods
+  '';
+
+  postInstall = ''
+    mkdir $out/share
+    cp -r assets mods $out/share
+  '';
+
+  meta = with lib; {
+    description = "A tactical 2D shooter played by up to 4 players online or on a shared screen";
+    homepage = "https://fishfight.org/";
+    license = with licenses; [ mit /* or */ asl20 ];
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3c28d18108c1..b6e7e678affe 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -423,6 +423,7 @@ mapAliases ({
   firefox-wrapper = throw "'firefox-wrapper' has been renamed to/replaced by 'firefox'"; # Converted to throw 2022-02-22
   firmwareLinuxNonfree = linux-firmware; # Added 2022-01-09
   fish-foreign-env = throw "fish-foreign-env has been replaced with fishPlugins.foreign-env"; # Added 2020-12-29, modified 2021-01-10
+  fishfight = jumpy; # Added 2022-08-03
   flameGraph = throw "'flameGraph' has been renamed to/replaced by 'flamegraph'"; # Converted to throw 2022-02-22
   flashplayer-standalone-debugger = throw "flashplayer-standalone-debugger has been removed as Adobe Flash Player is now deprecated"; # Added 2021-02-07
   flashplayer-standalone = throw "flashplayer-standalone has been removed as Adobe Flash Player is now deprecated"; # Added 2021-02-07
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd8dbfa2838e..bae05b8396b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32503,7 +32503,7 @@ with pkgs;
 
   fish-fillets-ng = callPackage ../games/fish-fillets-ng { };
 
-  fishfight = callPackage ../games/fishfight {
+  jumpy = callPackage ../games/jumpy {
     inherit (xorg) libX11 libXi;
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
   };
