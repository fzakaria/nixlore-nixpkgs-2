From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] budgie.budgie-backgrounds: init at 0.1
Date: Fri, 17 Feb 2023 03:06:26 +0000
Message-ID: <216737.patch.946e725671c7@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737/commits/946e725671c7fdaee8913727a8aeef6c065671d9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 .../budgie/budgie-backgrounds/default.nix     | 40 +++++++++++++++++++
 pkgs/desktops/budgie/default.nix              |  1 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/desktops/budgie/budgie-backgrounds/default.nix

diff --git a/pkgs/desktops/budgie/budgie-backgrounds/default.nix b/pkgs/desktops/budgie/budgie-backgrounds/default.nix
new file mode 100644
index 000000000000..67456ca4ff20
--- /dev/null
+++ b/pkgs/desktops/budgie/budgie-backgrounds/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, imagemagick
+, jhead
+, meson
+, ninja
+}:
+
+stdenv.mkDerivation rec {
+  pname = "budgie-backgrounds";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "BuddiesOfBudgie";
+    repo = "budgie-backgrounds";
+    rev = "v${version}";
+    hash = "sha256-pDFd+WvWOPgDoSffmX9mzjDQbhePsJV1wGqmPDcnOlw=";
+  };
+
+  nativeBuildInputs = [
+    imagemagick
+    jhead
+    meson
+    ninja
+  ];
+
+  preConfigure = ''
+    chmod +x ./scripts/optimizeImage.sh
+    patchShebangs ./scripts/optimizeImage.sh
+  '';
+
+  meta = with lib; {
+    description = "The default background set for the Budgie Desktop";
+    homepage = "https://github.com/BuddiesOfBudgie/budgie-backgrounds";
+    platforms = platforms.linux;
+    maintainers = [ maintainers.federicoschonborn ];
+    license = licenses.cc0;
+  };
+}
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 51da56e99b0e..9d6ede5595b5 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -1,6 +1,7 @@
 { lib, pkgs }:
 
 lib.makeScope pkgs.newScope (self: with self; {
+  budgie-backgrounds = callPackage ./budgie-backgrounds { };
   budgie-control-center = callPackage ./budgie-control-center { };
   budgie-desktop = callPackage ./budgie-desktop { };
   budgie-desktop-view = callPackage ./budgie-desktop-view { };
