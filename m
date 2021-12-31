From: "Finn Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-shepherd: init at 0.8.1
Date: Fri, 31 Dec 2021 18:02:25 +0000
Message-ID: <152982.patch.ed8962a61467@nixpkgs.nixlore.dev>
In-Reply-To: <152982@nixpkgs.nixlore.dev>
References: <152982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152982/commits/ed8962a61467bfb92bf9eece3af5280a2b203ff8
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/gnu-shepherd/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/misc/gnu-shepherd/default.nix

diff --git a/pkgs/misc/gnu-shepherd/default.nix b/pkgs/misc/gnu-shepherd/default.nix
new file mode 100644
index 000000000000..e55b9d1576e7
--- /dev/null
+++ b/pkgs/misc/gnu-shepherd/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, lib, fetchurl, guile, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "gnu-shepherd";
+  version = "0.8.1";
+
+  src = fetchurl {
+    url = "https://ftp.gnu.org/gnu/shepherd/shepherd-${version}.tar.gz";
+    sha256 = "sha256-0y/lhpS7U1C1/HKFzwyg2cfSQiGqWWnWxGTuPjrIP3U=";
+  };
+
+  configureFlags = [
+    "--localstatedir=/"
+  ];
+
+  buildInputs = [ guile ];
+  nativeBuildInputs = [ pkg-config guile ];
+
+  meta = with lib; {
+    homepage = "https://www.gnu.org/software/shepherd/";
+    description = "Service manager that looks after the herd of system services";
+    license = with licenses; [ gpl3Plus ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ kloenk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07d587b53c56..73abb6a4683e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5927,6 +5927,8 @@ with pkgs;
 
   gnuapl = callPackage ../development/interpreters/gnu-apl { };
 
+  gnu-shepherd = callPackage ../misc/gnu-shepherd { };
+
   dapl = callPackage ../development/interpreters/dzaima-apl {
     buildNativeImage = false;
     stdenv = stdenvNoCC;
