From: "Erik Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zsjed: patch Makefile
Date: Sat, 13 Feb 2021 02:18:23 +0000
Message-ID: <112959.patch.a2606395b241@nixpkgs.nixlore.dev>
In-Reply-To: <112959@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959/commits/a2606395b241e4e2e2b549a7a8b0f2f2d91f3a57
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zsjed/default.nix             | 16 +++++++---------
 .../tools/misc/zsjed/zsjed-0.3-Makefile.patch | 19 +++++++++++++++++++
 2 files changed, 26 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/tools/misc/zsjed/zsjed-0.3-Makefile.patch

diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
index 2149ccceb4af..843427701e04 100644
--- a/pkgs/tools/misc/zsjed/default.nix
+++ b/pkgs/tools/misc/zsjed/default.nix
@@ -3,7 +3,6 @@
 , fetchurl
 , findutils
 , gawk
-, gcc
 , lib
 , makeWrapper
 , stdenv
@@ -18,9 +17,12 @@ stdenv.mkDerivation rec {
     sha256 = "1rcrvrqjsv80ldz7cscqbrf98jb0yd2in97irrzlpask699z5k29";
   };
 
+  patches = [
+    ./zsjed-0.3-Makefile.patch
+  ];
+
   nativeBuildInputs = [
     diffutils
-    gcc
     makeWrapper
   ];
 
@@ -47,15 +49,11 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  # can't reuse the Makefile 'install' target, as it assumes the wrong prefix
-  # zsjed-mkls uses: sort find awk
-  installPhase = ''
-    runHook preInstall
+  installFlags = "DESTDIR=$out";
 
-    install -D -t $out/bin zsjed-collect zsjed-clear zsjed-spread zsjed-mkls
+  # zsjed-mkls uses: sort find awk
+  postInstall = ''
     wrapProgram $out/bin/zsjed-mkls --prefix PATH ":" "${lib.makeBinPath [coreutils findutils gawk]}"
-
-    runHook postInstall
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/misc/zsjed/zsjed-0.3-Makefile.patch b/pkgs/tools/misc/zsjed/zsjed-0.3-Makefile.patch
new file mode 100644
index 000000000000..a0c37559715e
--- /dev/null
+++ b/pkgs/tools/misc/zsjed/zsjed-0.3-Makefile.patch
@@ -0,0 +1,19 @@
+diff -u zsjed-0.3/Makefile zsjed-0.3.new/Makefile
+--- zsjed-0.3/Makefile	2018-01-01 17:21:55.000000000 +0100
++++ zsjed-0.3.new/Makefile	2021-02-20 12:48:25.988807315 +0100
+@@ -4,13 +4,12 @@
+ .PHONY: all
+ 
+ zsjed-%: %.cxx zsjed_seek.hpp
+-	g++ -std=c++14 -Wall $(CXXFLAGS) -o $@ $<
++	$(CXX) -std=c++14 -Wall $(CXXFLAGS) -o $@ $<
+ 
+ clean:
+ 	@rm -f $(TARGETS)
+ .PHONY: clean
+ 
+ install: $(TARGETS)
+-	mkdir -p $(DESTDIR)/usr/bin
+-	install -t $(DESTDIR)/usr/bin $^ zsjed-mkls
++	install -D -t $(DESTDIR)/bin $^ zsjed-mkls
+ .PHONY: install
