From: "mingchuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zug: init at 0.1.0
Date: Mon, 07 Aug 2023 17:54:49 +0000
Message-ID: <247777.patch.cd804caf4899@nixpkgs.nixlore.dev>
In-Reply-To: <247777@nixpkgs.nixlore.dev>
References: <247777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247777/commits/cd804caf4899fa3d1dd364e8349b978eb694f440
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zug/default.nix | 28 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/zug/default.nix

diff --git a/pkgs/development/libraries/zug/default.nix b/pkgs/development/libraries/zug/default.nix
new file mode 100644
index 000000000000..86ffaa693325
--- /dev/null
+++ b/pkgs/development/libraries/zug/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zug";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "arximboldi";
+    repo = "zug";
+    rev = "v${version}";
+    hash = "sha256-7xTMDhPIx1I1PiYNanGUsK8pdrWuemMWM7BW+NQs2BQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Transducers for C++ — Clojure style higher order push/pull sequence transformations";
+    homepage = "https://github.com/arximboldi/zug";
+    changelog = "https://github.com/arximboldi/zug/releases/tag/v${version}";
+    license = licenses.boost;
+    maintainers = with maintainers; [ sifmelcara ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c77c662369e9..de8c61377d6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25648,6 +25648,8 @@ with pkgs;
 
   zix = callPackage ../development/libraries/audio/zix { };
 
+  zug = callPackage ../development/libraries/zug { };
+
   zz = callPackage ../development/compilers/zz { };
 
   zziplib = callPackage ../development/libraries/zziplib { };
