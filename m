From: "Christopher League" <league@contrapunctus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clips: 6.30 -> 6.31
Date: Tue, 19 Jan 2021 07:53:42 +0000
Message-ID: <109914.patch.065ffc2d14cd@nixpkgs.nixlore.dev>
In-Reply-To: <109914@nixpkgs.nixlore.dev>
References: <109914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109914/commits/065ffc2d14cdde4543d2d3756695f0d0124feb49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 find-urls.nix                                 | 43 +++++++++++++++++++
 .../interpreters/clips/default.nix            | 21 +++++----
 2 files changed, 56 insertions(+), 8 deletions(-)
 create mode 100644 find-urls.nix

diff --git a/find-urls.nix b/find-urls.nix
new file mode 100644
index 000000000000..36ee84b3ef84
--- /dev/null
+++ b/find-urls.nix
@@ -0,0 +1,43 @@
+with import <nixpkgs> { };
+with lib;
+
+{ expr }:
+let
+  root = expr;
+
+  urls = map
+    (drv: drv.urls or [ drv.url ])
+    urlDependencies;
+
+  urlDependencies =
+    filter
+      (drv: isDerivation drv && (drv ? url || drv ? urls))
+      dependencies;
+
+  dependencies = map (x: x.value) (genericClosure {
+    startSet = map keyDrv (derivationsIn' root);
+    operator = { key, value }: map keyDrv (immediateDependenciesOf value);
+  });
+
+  derivationsIn' = x:
+    if !canEval x then [ ]
+    else if isDerivation x then optional (canEval x.drvPath) x
+    else if isList x then concatLists (map derivationsIn' x)
+    else if isAttrs x then concatLists (mapAttrsToList (n: v: addErrorContext "while finding tarballs in '${n}':" (derivationsIn' v)) x)
+    else [ ];
+
+  keyDrv = drv: if canEval drv.drvPath then { key = drv.drvPath; value = drv; } else { };
+
+  immediateDependenciesOf = drv:
+    concatLists (mapAttrsToList (n: v: derivationsIn v) (removeAttrs drv [ "meta" "passthru" ]));
+
+  derivationsIn = x:
+    if !canEval x then [ ]
+    else if isDerivation x then optional (canEval x.drvPath) x
+    else if isList x then concatLists (map derivationsIn x)
+    else [ ];
+
+  canEval = val: (builtins.tryEval val).success;
+
+in
+urls
diff --git a/pkgs/development/interpreters/clips/default.nix b/pkgs/development/interpreters/clips/default.nix
index d38fb8279f0b..1f977bb92484 100644
--- a/pkgs/development/interpreters/clips/default.nix
+++ b/pkgs/development/interpreters/clips/default.nix
@@ -1,18 +1,23 @@
 { lib, stdenv, fetchurl }:
 
-stdenv.mkDerivation {
-  version = "6.30";
+stdenv.mkDerivation rec {
   pname = "clips";
+  version = "6.31";
+
   src = fetchurl {
-    url = "mirror://sourceforge/clipsrules/CLIPS/6.30/clips_core_source_630.tar.Z";
-    sha256 = "1r0m59l3mk9cwzq3nmyr5qxrlkzp3njls4hfv8ml85dmqh7n3ysy";
+    url = "mirror://sourceforge/clipsrules/CLIPS/${version}/clips_core_source_${builtins.replaceStrings [ "." ] [ "" ] version}.tar.gz";
+    sha256 = "165k0z7dsv04q432sanmw0jxmxwf56cnhsdfw5ffjqxd3lzkjnv6";
   };
-  buildPhase = ''
-    make -C core -f ../makefiles/makefile.gcc
-  '';
+
+  makeFlags = [
+    "-C"
+    "core"
+  ];
+
   installPhase = ''
     install -D -t $out/bin core/clips
   '';
+
   meta = with lib; {
     description = "A Tool for Building Expert Systems";
     homepage = "http://www.clipsrules.net/";
@@ -23,7 +28,7 @@ stdenv.mkDerivation {
       easier to implement and maintain than an algorithmic solution.
     '';
     license = licenses.publicDomain;
-    maintainers = [maintainers.league];
+    maintainers = [ maintainers.league ];
     platforms = platforms.linux;
   };
 }
