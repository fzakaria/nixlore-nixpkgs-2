From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadcode: unstable-2016-07-24 -> unstable-2019-04-27
Date: Fri, 29 Sep 2023 03:07:59 +0000
Message-ID: <257946.patch.bfa1949af3ec@nixpkgs.nixlore.dev>
In-Reply-To: <257946@nixpkgs.nixlore.dev>
References: <257946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257946/commits/bfa1949af3ecf3eb9e2742eb624ac84b2ce91906
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/deadcode/default.nix | 39 +++++++++++----------
 pkgs/development/tools/deadcode/go.mod      | 11 ++++++
 pkgs/development/tools/deadcode/go.sum      | 14 ++++++++
 3 files changed, 45 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/tools/deadcode/go.mod
 create mode 100644 pkgs/development/tools/deadcode/go.sum

diff --git a/pkgs/development/tools/deadcode/default.nix b/pkgs/development/tools/deadcode/default.nix
index c5074cd03776..39532a1c2f29 100644
--- a/pkgs/development/tools/deadcode/default.nix
+++ b/pkgs/development/tools/deadcode/default.nix
@@ -1,31 +1,32 @@
-{ buildGoPackage
-, lib
-, fetchFromGitHub
-}:
+{ buildGoModule, lib, fetchFromGitHub }:
 
-# TODO(yl): should we package https://github.com/remyoudompheng/go-misc instead of
-# the standalone extract of deadcode from it?
-buildGoPackage rec {
-  pname = "deadcode-unstable";
-  version = "2016-07-24";
-  rev = "210d2dc333e90c7e3eedf4f2242507a8e83ed4ab";
-
-  goPackagePath = "github.com/tsenart/deadcode";
-  excludedPackages = "cmd/fillswitch/test-fixtures";
+buildGoModule rec {
+  pname = "deadcode";
+  version = "unstable-2019-04-27";
 
   src = fetchFromGitHub {
-    inherit rev;
-
-    owner = "tsenart";
-    repo = "deadcode";
-    sha256 = "05kif593f4wygnrq2fdjhn7kkcpdmgjnykcila85d0gqlb1f36g0";
+    owner = "remyoudompheng";
+    repo = "go-misc";
+    rev = "2d6ac652a50e368c874b15d00ea5e346e240e906";
+    hash = "sha256-Kp6AlV86KjZARaxO9zcfIdT/zjZch5P3Nzmo/d36dBI=";
   };
 
+  vendorHash = "sha256-/Mnt7JeLoFiIBxQ/5zqTzea+CHaV7YXKPIA6BECmOdg=";
+
+  preBuild = ''
+    # Fix outdated go.mod & go.sum
+    cp ${./go.mod} go.mod
+    cp ${./go.sum} go.sum
+  '';
+
+  subPackages = [ "deadcode" ];
+
+  ldflags = [ "-s" "-w" ];
+
   meta = with lib; {
     description = "Very simple utility which detects unused declarations in a Go package";
     homepage = "https://github.com/remyoudompheng/go-misc/tree/master/deadcode";
     license = licenses.bsd3;
     maintainers = with maintainers; [ kalbasit ];
-    platforms = platforms.linux ++ platforms.darwin;
   };
 }
diff --git a/pkgs/development/tools/deadcode/go.mod b/pkgs/development/tools/deadcode/go.mod
new file mode 100644
index 000000000000..ebcddf4b2485
--- /dev/null
+++ b/pkgs/development/tools/deadcode/go.mod
@@ -0,0 +1,11 @@
+module github.com/remyoudompheng/go-misc
+
+go 1.12
+
+require (
+	github.com/remyoudompheng/go-dbus v0.0.0-20121104212943-b7232d34b1d5
+	github.com/remyoudompheng/go-liblzma v0.0.0-20190506200333-81bf2d431b96
+	golang.org/x/net v0.0.0-20190213061140-3a22650c66bd
+	golang.org/x/text v0.3.0
+	golang.org/x/tools v0.0.0-20190228203856-589c23e65e65
+)
diff --git a/pkgs/development/tools/deadcode/go.sum b/pkgs/development/tools/deadcode/go.sum
new file mode 100644
index 000000000000..d2a9107a7818
--- /dev/null
+++ b/pkgs/development/tools/deadcode/go.sum
@@ -0,0 +1,14 @@
+github.com/golang/protobuf v1.2.0/go.mod h1:6lQm79b+lXiMfvg/cZm0SGofjICqVBUtrP5yJMmIC1U=
+github.com/remyoudompheng/go-dbus v0.0.0-20121104212943-b7232d34b1d5 h1:CvqZS4QYHBRvx7AeFdimd16HCbLlYsvQMcKDACpJW/c=
+github.com/remyoudompheng/go-dbus v0.0.0-20121104212943-b7232d34b1d5/go.mod h1:+u151txRmLpwxBmpYn9z3d1sdJdjRPQpsXuYeY9jNls=
+github.com/remyoudompheng/go-liblzma v0.0.0-20190506200333-81bf2d431b96 h1:J8J/cgLDRuqXJnwIrRDBvtl+LLsdg7De74znW/BRRq4=
+github.com/remyoudompheng/go-liblzma v0.0.0-20190506200333-81bf2d431b96/go.mod h1:90HvCY7+oHHUKkbeMCiHt1WuFR2/hPJ9QrljDG+v6ls=
+golang.org/x/net v0.0.0-20180724234803-3673e40ba225/go.mod h1:mL1N/T3taQHkDXs73rZJwtUhF3w3ftmwwsq0BUmARs4=
+golang.org/x/net v0.0.0-20190213061140-3a22650c66bd h1:HuTn7WObtcDo9uEEU7rEqL0jYthdXAmZ6PP+meazmaU=
+golang.org/x/net v0.0.0-20190213061140-3a22650c66bd/go.mod h1:mL1N/T3taQHkDXs73rZJwtUhF3w3ftmwwsq0BUmARs4=
+golang.org/x/sync v0.0.0-20181108010431-42b317875d0f/go.mod h1:RxMgew5VJxzue5/jJTE5uejpjVlOe/izrB70Jof72aM=
+golang.org/x/text v0.3.0 h1:g61tztE5qeGQ89tm6NTjjM9VPIm088od1l6aSorWRWg=
+golang.org/x/text v0.3.0/go.mod h1:NqM8EUOU14njkJ3fqMW+pc6Ldnwhi/IjpwHt7yyuwOQ=
+golang.org/x/tools v0.0.0-20190228203856-589c23e65e65 h1:BBwyOPVomIgLIdstraZlzhvsU8izPeuJ/kpowjK4+Y4=
+golang.org/x/tools v0.0.0-20190228203856-589c23e65e65/go.mod h1:9Yl7xja0Znq3iFh3HoIrodX9oNMXvdceNzlUR8zjMvY=
+google.golang.org/appengine v1.4.0/go.mod h1:xpcJRLb0r/rnEns0DIKYYv+WjYCduHsrkT7/EB5XEv4=
