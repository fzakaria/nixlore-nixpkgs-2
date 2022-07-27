From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-math: init at 0.3.4
Date: Wed, 27 Jul 2022 15:07:42 +0000
Message-ID: <183108.patch.8b25fb4e4c65@nixpkgs.nixlore.dev>
In-Reply-To: <183108@nixpkgs.nixlore.dev>
References: <183108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183108/commits/8b25fb4e4c6587f58b4401f6a407c99e2359342e
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/fira-math/default.nix | 29 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/data/fonts/fira-math/default.nix

diff --git a/pkgs/data/fonts/fira-math/default.nix b/pkgs/data/fonts/fira-math/default.nix
new file mode 100644
index 000000000000..fedf34b78f69
--- /dev/null
+++ b/pkgs/data/fonts/fira-math/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchurl, stdenv }:
+
+let
+  pname = "fira-math";
+  version = "0.3.4";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchurl {
+    url = "https://github.com/firamath/firamath/releases/download/v${version}/FiraMath-Regular.otf";
+    sha256 = "sha256-ICjL091NjAzxYIUg60dZlWqDpnkx17bY58MTUgGG41s=";
+    name = "FiraMath-Regular.otf";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -D $src -t $out/share/fonts/opentype/
+  '';
+
+  meta = with lib; {
+    description = "Math font with Unicode math support based on FiraSans and FiraGO";
+    homepage = "https://github.com/firamath/firamath";
+    license = licenses.ofl;
+    maintainers = [ maintainers.loicreynier ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d1d7a0cabe6..ac86d9d8c80c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25744,6 +25744,8 @@ with pkgs;
 
   fira-go = callPackage ../data/fonts/fira-go { };
 
+  fira-math = callPackage ../data/fonts/fira-math { };
+
   fira-mono = callPackage ../data/fonts/fira-mono { };
 
   flat-remix-icon-theme = callPackage ../data/icons/flat-remix-icon-theme {
