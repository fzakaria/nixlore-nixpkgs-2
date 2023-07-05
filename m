From: "Daniel Albert" <git@esclear.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epson-tm-m30ii: init at 3.0.0.0
Date: Wed, 05 Jul 2023 21:56:14 +0000
Message-ID: <241780.patch.d78604229718@nixpkgs.nixlore.dev>
In-Reply-To: <241780@nixpkgs.nixlore.dev>
References: <241780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241780/commits/d7860422971822a4513f8e8971d402019ea02acc
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/epson-tm-m30ii/default.nix | 40 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/misc/drivers/epson-tm-m30ii/default.nix

diff --git a/pkgs/misc/drivers/epson-tm-m30ii/default.nix b/pkgs/misc/drivers/epson-tm-m30ii/default.nix
new file mode 100644
index 000000000000..9de23967499e
--- /dev/null
+++ b/pkgs/misc/drivers/epson-tm-m30ii/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchurl, cups, cmake }:
+
+stdenv.mkDerivation {
+  pname = "epson-tm-m30ii";
+  version = "3.0.0.0";
+
+  src = fetchurl {
+    url = "https://www.epson-biz.com/modules/pos/download.php?fid=9468";
+    curlOptsList = ["-X" "POST" "-H" "Cookie: service=pos" "--data-raw" "DownloadSubmit=Download..."];
+    hash = "sha256-gQU0DyKw/wwwjK1cyF4Nnh6F1k6lCgIPq6ctmCfUjB0=";
+    name = "epson-tm-m30ii.tar.gz";
+  };
+
+  buildInputs = [ cups cmake ];
+
+  installPhase = ''
+    mkdir -p $out/lib/cups/filter
+    install -s rastertotmtr $out/lib/cups/filter
+
+    install -m 755 -d $out/share/cups/model/EPSON
+    install -m 755 ../ppd/*.ppd $out/share/cups/model/EPSON
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.epson-biz.com/modules/pos/index.php?page=prod&pcat=3&pid=6370";
+    description = "Driver for the EPSON TM-m30II thermal printer";
+    longDescription = ''
+      Epson thermal printer driver for the TM-m30ii printer for Linux
+      and the corresponding PPD files.
+
+      To use the driver adjust your configuration.nix file:
+        services.printing = {
+          enable = true;
+          drivers = [ pkgs.${pname} ];
+        };'';
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ esclear ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0f76053ee29..1e3240d6d349 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37437,6 +37437,8 @@ with pkgs;
 
   epson-201106w = callPackage ../misc/drivers/epson-201106w { };
 
+  epson-tm-m30ii = callPackage ../misc/drivers/epson-tm-m30ii { };
+
   epson-workforce-635-nx625-series = callPackage ../misc/drivers/epson-workforce-635-nx625-series { };
 
   foomatic-db = callPackage ../misc/cups/drivers/foomatic-db {};
