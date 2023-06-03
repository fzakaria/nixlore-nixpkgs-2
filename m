From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ansilove: init at 4.2.0
Date: Sat, 03 Jun 2023 09:17:40 +0000
Message-ID: <235730.patch.7675d6ab7a98@nixpkgs.nixlore.dev>
In-Reply-To: <235730@nixpkgs.nixlore.dev>
References: <235730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235730/commits/7675d6ab7a9820216ab298faa5c2b2525b6bda13
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/ansilove/default.nix             | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/graphics/ansilove/default.nix

diff --git a/pkgs/applications/graphics/ansilove/default.nix b/pkgs/applications/graphics/ansilove/default.nix
new file mode 100644
index 000000000000..1020333eb09a
--- /dev/null
+++ b/pkgs/applications/graphics/ansilove/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, libansilove
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ansilove";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ansilove";
+    repo = pname;
+    rev = version;
+    hash = "sha256-cIJBerIbVY/V2LVupBLapmeHDWlBd49M5IjKPFM5OcE=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libansilove ];
+
+  meta = with lib; {
+    homepage = "https://www.ansilove.org/";
+    description = "ANSI and ASCII art to PNG converter in C";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ foo-dogsquared ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12e007fe9122..dd25e004ff03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -298,6 +298,8 @@ with pkgs;
 
   ansi = callPackage ../development/tools/ansi { };
 
+  ansilove = callPackage ../applications/graphics/ansilove { };
+
   ares-rs = callPackage ../tools/security/ares-rs { };
 
   arti = callPackage ../tools/security/arti {
