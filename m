From: "t-spr" <tspr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] init at 11.0.2
Date: Mon, 29 May 2023 14:16:38 +0000
Message-ID: <234804.patch.de988db9c97e@nixpkgs.nixlore.dev>
In-Reply-To: <234804@nixpkgs.nixlore.dev>
References: <234804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234804/commits/de988db9c97e37cfec8418f18d872ce6d53cd1f4
X-GitHub-Login: t-spr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libcs50/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/libcs50/default.nix

diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
new file mode 100644
index 000000000000..a1c466c0a826
--- /dev/null
+++ b/pkgs/development/libraries/libcs50/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "libcs50";
+  version = "11.0.2";
+
+  src = fetchFromGitHub {
+    owner = "cs50";
+    repo = "libcs50";
+    rev = "v${version}";
+    hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
+  };
+
+  installPhase = ''
+    mkdir $out
+    cp -R build/lib $out/lib
+    cp -R build/include $out/include
+    ln -sf $out/lib/libcs50.so.11.0.2 $out/lib/libcs50.so.11
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/cs50/libcs50";
+    description = "CS50 Library for C";
+    license = licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0590d9d12b6..4729671a4ab3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40710,4 +40710,6 @@ with pkgs;
   isolate = callPackage ../tools/security/isolate { };
 
   reindeer = callPackage ../development/tools/reindeer { };
+
+  libcs50 = callPackage ../development/libraries/libcs50 { };
 }
