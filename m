From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eww: 0.4.0 -> unstable-2023-06-10
Date: Sun, 25 Jun 2023 20:28:56 +0000
Message-ID: <239826.patch.5b3a1b7c2093@nixpkgs.nixlore.dev>
In-Reply-To: <239826@nixpkgs.nixlore.dev>
References: <239826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239826/commits/5b3a1b7c2093b8a33027e4a9335ed65196b2fb7f
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elkowar/eww/compare/v0.4.0...25e50eda46379bccd8a7887c18ee35833e0460e8
---
 .../window-managers/eww/Cargo.lock.patch       | 11 -----------
 .../window-managers/eww/default.nix            | 18 +++++++++---------
 2 files changed, 9 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/eww/Cargo.lock.patch

diff --git a/pkgs/applications/window-managers/eww/Cargo.lock.patch b/pkgs/applications/window-managers/eww/Cargo.lock.patch
deleted file mode 100644
index 571592b1d698..000000000000
--- a/pkgs/applications/window-managers/eww/Cargo.lock.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -406,7 +406,7 @@ dependencies = [
- 
- [[package]]
- name = "eww"
--version = "0.3.0"
-+version = "0.4.0"
- dependencies = [
-  "anyhow",
-  "bincode",
diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
index 4e74fcd26e77..1a728f39f8b5 100644
--- a/pkgs/applications/window-managers/eww/default.nix
+++ b/pkgs/applications/window-managers/eww/default.nix
@@ -11,25 +11,25 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "eww";
-  version = "0.4.0";
+  version = "unstable-2023-06-10";
 
   src = fetchFromGitHub {
     owner = "elkowar";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-wzgWx3QxZvCAzRKLFmo/ru8hsIQsEDNeb4cPdlEyLxE=";
+    repo = "eww";
+    rev = "25e50eda46379bccd8a7887c18ee35833e0460e8";
+    hash = "sha256-8e6gHSg6FDp6nU5v89D44Tqb1lR5aQpS0lXOVqzoUS4=";
   };
 
-  cargoSha256 = "sha256-9RfYDF31wFYylhZv53PJpZofyCdMiUiH/nhRB2Ni/Is=";
-
-  cargoPatches = [ ./Cargo.lock.patch ];
+  cargoHash = "sha256-dC7yVJdR7mO0n+sxWwigM1Q4tbDv5ZuOINHHlUIPdA0=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ gtk3 gdk-pixbuf ] ++ lib.optional withWayland gtk-layer-shell;
 
-  buildNoDefaultFeatures = withWayland;
-  buildFeatures = lib.optional withWayland "wayland";
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    (if withWayland then "wayland" else "x11")
+  ];
 
   cargoBuildFlags = [ "--bin" "eww" ];
 
