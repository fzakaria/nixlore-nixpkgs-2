From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] joshuto: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:52 +0000
Message-ID: <179279.patch.a0b1b66a067d@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/a0b1b66a067d0a7709a8bf683d1fba722d991be6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/joshuto/default.nix         | 24 +++++++++++++++++++
 pkgs/applications/misc/joshuto/default.nix    | 24 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 25 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/applications/file-managers/joshuto/default.nix
 delete mode 100644 pkgs/applications/misc/joshuto/default.nix

diff --git a/pkgs/applications/file-managers/joshuto/default.nix b/pkgs/applications/file-managers/joshuto/default.nix
new file mode 100644
index 000000000000..024334aca506
--- /dev/null
+++ b/pkgs/applications/file-managers/joshuto/default.nix
@@ -0,0 +1,24 @@
+{ lib, rustPlatform, fetchFromGitHub, stdenv, SystemConfiguration, Foundation }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "joshuto";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "kamiyaa";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-RbA7MM/3u2LJG6QD5f15E/XoLwHMkPasx0ht4PqV/jc=";
+  };
+
+  cargoSha256 = "sha256-vhTfAoAwDJ9BjhgUEkV2H+KAetJR1YqwaZ7suF6yMXA=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ SystemConfiguration Foundation ];
+
+  meta = with lib; {
+    description = "Ranger-like terminal file manager written in Rust";
+    homepage = "https://github.com/kamiyaa/joshuto";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/applications/misc/joshuto/default.nix b/pkgs/applications/misc/joshuto/default.nix
deleted file mode 100644
index 024334aca506..000000000000
--- a/pkgs/applications/misc/joshuto/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, SystemConfiguration, Foundation }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "joshuto";
-  version = "0.9.3";
-
-  src = fetchFromGitHub {
-    owner = "kamiyaa";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-RbA7MM/3u2LJG6QD5f15E/XoLwHMkPasx0ht4PqV/jc=";
-  };
-
-  cargoSha256 = "sha256-vhTfAoAwDJ9BjhgUEkV2H+KAetJR1YqwaZ7suF6yMXA=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [ SystemConfiguration Foundation ];
-
-  meta = with lib; {
-    description = "Ranger-like terminal file manager written in Rust";
-    homepage = "https://github.com/kamiyaa/joshuto";
-    license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ figsoda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c06effdc4978..3f37bd8f38ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7471,7 +7471,7 @@ with pkgs;
 
   jo = callPackage ../development/tools/jo { };
 
-  joshuto = callPackage ../applications/misc/joshuto {
+  joshuto = callPackage ../applications/file-managers/joshuto {
     inherit (darwin.apple_sdk.frameworks) SystemConfiguration Foundation;
   };
 
