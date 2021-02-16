From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] slurp: rename from tools/misc to tools/wayland
Date: Tue, 16 Feb 2021 15:38:50 +0000
Message-ID: <113319.patch.70066b0191d4@nixpkgs.nixlore.dev>
In-Reply-To: <113319@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319/commits/70066b0191d46fd87f0fb53af202eb0796010767
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/slurp/default.nix    | 39 -----------------------
 pkgs/tools/wayland/slurp/default.nix | 47 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 +--
 3 files changed, 49 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/tools/misc/slurp/default.nix
 create mode 100644 pkgs/tools/wayland/slurp/default.nix

diff --git a/pkgs/tools/misc/slurp/default.nix b/pkgs/tools/misc/slurp/default.nix
deleted file mode 100644
index ed4bb0037fbe..000000000000
--- a/pkgs/tools/misc/slurp/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config
-, cairo, libxkbcommon, wayland, wayland-protocols
-, buildDocs ? true, scdoc
-}:
-
-stdenv.mkDerivation rec {
-  pname = "slurp";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "emersion";
-    repo = "slurp";
-    rev = "v${version}";
-    sha256 = "1fby2v2ylcadgclds05wpkl9xi2r9dfz49dqyqpn20rjv1wnz3jv";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ] ++ lib.optional buildDocs scdoc;
-
-  buildInputs = [
-    cairo
-    libxkbcommon
-    wayland
-    wayland-protocols
-  ];
-
-  mesonFlags = lib.optional buildDocs "-Dman-pages=enabled";
-
-  meta = with lib; {
-    description = "Select a region in a Wayland compositor";
-    homepage = "https://github.com/emersion/slurp";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ buffet ];
-  };
-}
diff --git a/pkgs/tools/wayland/slurp/default.nix b/pkgs/tools/wayland/slurp/default.nix
new file mode 100644
index 000000000000..107ef68da565
--- /dev/null
+++ b/pkgs/tools/wayland/slurp/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, cairo
+, libxkbcommon
+, wayland
+, wayland-protocols
+, buildDocs ? true, scdoc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "slurp";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "emersion";
+    repo = "slurp";
+    rev = "v${version}";
+    sha256 = "1fby2v2ylcadgclds05wpkl9xi2r9dfz49dqyqpn20rjv1wnz3jv";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ] ++ lib.optional buildDocs scdoc;
+
+  buildInputs = [
+    cairo
+    libxkbcommon
+    wayland
+    wayland-protocols
+  ];
+
+  mesonFlags = lib.optional buildDocs "-Dman-pages=enabled";
+
+  meta = with lib; {
+    description = "Select a region in a Wayland compositor";
+    homepage = "https://github.com/emersion/slurp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ buffet ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59051acbf709..e366d56108bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1968,6 +1968,8 @@ in
 
   kanshi = callPackage ../tools/wayland/kanshi { };
 
+  slurp = callPackage ../tools/wayland/slurp { };
+
   clipster = callPackage ../tools/misc/clipster { };
 
   contrast = callPackage ../applications/accessibility/contrast { };
@@ -24823,8 +24825,6 @@ in
 
   slrn = callPackage ../applications/networking/newsreaders/slrn { };
 
-  slurp = callPackage ../tools/misc/slurp { };
-
   sniproxy = callPackage ../applications/networking/sniproxy { };
 
   sooperlooper = callPackage ../applications/audio/sooperlooper { };
