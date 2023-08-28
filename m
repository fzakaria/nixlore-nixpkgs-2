From: "Ashvith Shetty" <113123021+Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tau-helium: init at 1.5.8
Date: Mon, 28 Aug 2023 05:02:08 +0000
Message-ID: <251902.patch.d60b11202916@nixpkgs.nixlore.dev>
In-Reply-To: <251902@nixpkgs.nixlore.dev>
References: <251902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251902/commits/d60b11202916e111f602592b2cfb903f6ac923a8
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/tau-helium/default.nix | 39 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/data/themes/tau-helium/default.nix

diff --git a/pkgs/data/themes/tau-helium/default.nix b/pkgs/data/themes/tau-helium/default.nix
new file mode 100644
index 0000000000000..eb78576decfe8
--- /dev/null
+++ b/pkgs/data/themes/tau-helium/default.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  dart-sass,
+  ninja
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tau-helium";
+  version = "1.5.8";
+
+  src = fetchFromGitHub {
+    owner = "tau-OS";
+    repo = "tau-helium";
+    rev = finalAttrs.version;
+    hash = "sha256-IsNVA5lpcgggZU1bAFiJr9QsPuytkBUa3P3ixHOCkcE=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    dart-sass
+    ninja
+  ];
+
+  mesonFlags = [
+    "-Dgtk4=true"
+    "-Dshell=false"
+  ];
+
+  meta = with lib; {
+    description = "The GTK/GNOME Shell theme for tauOS";
+    homepage = "https://github.com/tau-OS/tau-helium";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ashvith-shetty ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6a4bda527546..0c3c65e3b6e0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30266,6 +30266,8 @@ with pkgs;
 
   tau-hydrogen = callPackage ../data/icons/tau-hydrogen { };
 
+  tau-helium = callPackage ../data/themes/tau-helium { };
+
   theme-jade1 = callPackage ../data/themes/jade1 { };
 
   theme-obsidian2 = callPackage ../data/themes/obsidian2 { };
