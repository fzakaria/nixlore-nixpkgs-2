From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/37] python.pkgs.binwalk: fix expression
Date: Tue, 03 Nov 2020 11:05:56 +0000
Message-ID: <102613.patch.ca69df7d1a0f@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/ca69df7d1a0fd901ecb0ba0d8b912a78809600e7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/binwalk/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
index b2424cf9f298..f34a61445001 100644
--- a/pkgs/development/python-modules/binwalk/default.nix
+++ b/pkgs/development/python-modules/binwalk/default.nix
@@ -22,6 +22,10 @@
 let
   visualizationSupport = (pyqtgraph != null) && (matplotlib != null);
   version = "2.2.0";
+
+  runtimeDeps = [
+    zlib xz ncompress gzip bzip2 gnutar p7zip cabextract cramfsswap cramfsprogs sasquatch squashfsTools lzma 
+  ];
 in
 buildPythonPackage {
   pname = "binwalk";
@@ -34,8 +38,7 @@ buildPythonPackage {
     sha256 = "1bxgj569fzwv6jhcbl864nmlsi9x1k1r20aywjxc8b9b1zgqrlvc";
   };
 
-  requiredPythonModules = [ zlib xz ncompress gzip bzip2 gnutar p7zip cabextract cramfsswap cramfsprogs sasquatch squashfsTools lzma pycrypto ]
-  ++ stdenv.lib.optionals visualizationSupport [ matplotlib pyqtgraph ];
+  requiredPythonModules = [ pycrypto ] ++ stdenv.lib.optionals visualizationSupport [ matplotlib pyqtgraph ];
 
   # setup.py only installs version.py during install, not test
   postPatch = ''
@@ -47,6 +50,10 @@ buildPythonPackage {
     HOME=$(mktemp -d)
   '';
 
+  makeWrapperArgs = [
+    "--prefix PATH : ${stdenv.lib.makeBinPath runtimeDeps}"
+  ];
+
   checkInputs = [ nose ];
 
   meta = with stdenv.lib; {
