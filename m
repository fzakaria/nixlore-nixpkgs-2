From: "Alexander Abrosimov" <alexander.n.abrosimov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pawn: init at 4.0.5749
Date: Wed, 14 Oct 2020 23:33:41 +0000
Message-ID: <100531.patch.e166eb60cd86@nixpkgs.nixlore.dev>
In-Reply-To: <100531@nixpkgs.nixlore.dev>
References: <100531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100531/commits/e166eb60cd86d8e3ea85b0394743e56eac5ab759
X-GitHub-Login: panurg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 +++
 pkgs/development/compilers/pawn/default.nix | 47 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/compilers/pawn/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 52262d6e3ab1..4529d2212336 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6539,6 +6539,12 @@
     githubId = 1788628;
     name = "pandaman";
   };
+  panurg = {
+    email = "alexander.n.abrosimov@gmail.com";
+    github = "panurg";
+    githubId = 3534692;
+    name = "Alexander Abrosimov";
+  };
   paperdigits = {
     email = "mica@silentumbrella.com";
     github = "paperdigits";
diff --git a/pkgs/development/compilers/pawn/default.nix b/pkgs/development/compilers/pawn/default.nix
new file mode 100644
index 000000000000..83564413ee5a
--- /dev/null
+++ b/pkgs/development/compilers/pawn/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchzip, pkgs }:
+
+stdenv.mkDerivation rec {
+  pname = "pawn";
+  version = "4.0.5749";
+
+  src = fetchzip {
+    url = "https://www.compuphase.com/${pname}/${pname}-${version}.zip";
+    sha256 = "1qj2n0xql2bmgvng7q7xf7113bgi2kqgaq9jp0dmys3nc3vm123f";
+    stripRoot = false;
+  };
+  buildInputs = with pkgs; [ cmake gcc_multi ];
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp pawncc $out/bin
+    cp stategraph $out/bin
+    cp pawndisasm $out/bin
+    cp pawndbg $out/bin
+    cp pawnrun $out/bin
+    mkdir -p $out/lib
+    cp *.so $out/lib
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A simple, typeless, 32-bit “scripting” language with a C-like syntax";
+    longDescription = ''
+      Pawn is a simple, typeless, 32-bit extension language with a C-like syntax.
+      The Pawn compiler outputs P-code (or bytecode) that subsequently runs on an
+      abstract machine. Execution speed, stability, simplicity and a small footprint
+      were essential design criterions for both the language and the abstract
+      machine.
+    '';
+    homepage = https://www.compuphase.com/pawn/pawn.htm;
+    changelog = https://www.compuphase.com/pawn/pawnhistory.htm;
+    license = [
+      licenses.asl20
+      {
+        fullName = "An exception clause to explicitly permit static linking of the library to commercial application";
+        url = "https://www.compuphase.com/pawn/pawn.htm#APACHE_EXCEPTION";
+      }
+    ];
+    maintainers = [ maintainers.panurg ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb139e7a8908..c0de7bfe6fe5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9615,6 +9615,8 @@ in
 
   open-watcom-bin = callPackage ../development/compilers/open-watcom-bin { };
 
+  pawn = callPackage ../development/compilers/pawn { };
+
   pforth = callPackage ../development/compilers/pforth {};
 
   picat = callPackage ../development/compilers/picat { };
