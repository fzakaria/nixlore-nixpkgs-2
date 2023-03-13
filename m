From: "xEgoist" <egoist@egoistic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dc3dd: init at 7.3.0
Date: Mon, 13 Mar 2023 10:49:22 +0000
Message-ID: <220975.patch.81e829097618@nixpkgs.nixlore.dev>
In-Reply-To: <220975@nixpkgs.nixlore.dev>
References: <220975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220975/commits/81e829097618b49712c7dcf2809b7f5cd146e018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/dc3dd/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/system/dc3dd/default.nix

diff --git a/pkgs/tools/system/dc3dd/default.nix b/pkgs/tools/system/dc3dd/default.nix
new file mode 100644
index 000000000000..d64d0d454e42
--- /dev/null
+++ b/pkgs/tools/system/dc3dd/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchzip }:
+
+stdenv.mkDerivation rec {
+  pname = "dc3dd";
+  version = "7.3.0";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/dc3dd/dc3dd-${version}.zip";
+    sha256 = "pYr9A9444yC0nYDOf9oDGqgzgQ5Qgtt+J4M7J35HpQg=";
+  };
+  preConfigure = "chmod +x ./configure";
+  configureFlags = [
+  "--infodir=$info/share/info"
+  ] ++ (if stdenv.isDarwin then ["gl_cv_func_stpncpy=yes"] else []);
+  meta = with lib; {
+    description = "A patch to the GNU dd program, this version has several features intended for forensic acquisition of data.";
+
+    homepage = "https://sourceforge.net/projects/dc3dd/";
+
+    license = licenses.gpl3;
+
+    platforms = platforms.all;
+    maintainers = with maintainers; [ xEgoist ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ac2d1d0abdd..abda07867122 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6515,6 +6515,8 @@ with pkgs;
 
   dbench = callPackage ../development/tools/misc/dbench { };
 
+  dc3dd = callPackage ../tools/system/dc3dd { };
+
   dclxvi = callPackage ../development/libraries/dclxvi { };
 
   dconf2nix = callPackage ../development/tools/haskell/dconf2nix { };
