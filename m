From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayhide: init at 0.2.1
Date: Sat, 19 Nov 2022 11:25:40 +0000
Message-ID: <201879.patch.7e36ed7d1d0b@nixpkgs.nixlore.dev>
In-Reply-To: <201879@nixpkgs.nixlore.dev>
References: <201879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201879/commits/7e36ed7d1d0bf3b9556134b9a08d8d1fa2f56ee8
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../window-managers/sway/swayhide.nix         | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/window-managers/sway/swayhide.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7a28c2527642..c3975bff1aa6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8231,6 +8231,12 @@
       fingerprint = "66D1 3048 2B5F 2069 81A6  6B83 6F98 7CCF 224D 20B9";
     }];
   };
+  luftmensch-luftmensch = {
+    name = "Valentino Bocchetti";
+    email = "valentinobocchetti59@gmail.com";
+    github = "luftmensch-luftmensch";
+    githubId = 65391343;
+  };
   luispedro = {
     email = "luis@luispedro.org";
     github = "luispedro";
diff --git a/pkgs/applications/window-managers/sway/swayhide.nix b/pkgs/applications/window-managers/sway/swayhide.nix
new file mode 100644
index 000000000000..225698e42b28
--- /dev/null
+++ b/pkgs/applications/window-managers/sway/swayhide.nix
@@ -0,0 +1,28 @@
+ {
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "swayhide";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "NomisIV";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-ICDz3oDuXl/DAO4njoLJuv7hRXt76nGPPQlBVcc+hZo=";
+  };
+
+  cargoSha256 = "sha256-N3fuBnz8kKO5ncwbVx7ED4ufmXoTY6zNiW+8UcJigCA=";
+
+  meta = with lib; {
+    description = "A window swallower for swaywm";
+    homepage    = "https://github.com/NomisIV/swayhide/";
+    license     = licenses.gpl3Plus;
+    maintainers = with maintainers; [ luftmensch-luftmensch ];
+    platforms   = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b406a4a68553..f52f170c5d0b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29407,6 +29407,7 @@ with pkgs;
   sway = callPackage ../applications/window-managers/sway/wrapper.nix { };
   swaybg = callPackage ../applications/window-managers/sway/bg.nix { };
   swayidle = callPackage ../applications/window-managers/sway/idle.nix { };
+  swayhide = callPackage ../applications/window-managers/sway/swayhide.nix { };
   swaylock = callPackage ../applications/window-managers/sway/lock.nix { };
   swayws = callPackage ../applications/window-managers/sway/ws.nix { };
   swaywsr = callPackage ../applications/window-managers/sway/wsr.nix { };
