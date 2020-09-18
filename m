From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] log4c: init at 1.2.4
Date: Fri, 18 Sep 2020 14:49:51 +0000
Message-ID: <98217.patch.64e753973f55@nixpkgs.nixlore.dev>
In-Reply-To: <98217@nixpkgs.nixlore.dev>
References: <98217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98217/commits/64e753973f55e50ffc31dfd7826b1af79cf6c283
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/log4c/default.nix | 26 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/log4c/default.nix

diff --git a/pkgs/development/libraries/log4c/default.nix b/pkgs/development/libraries/log4c/default.nix
new file mode 100644
index 000000000000..889c8553e232
--- /dev/null
+++ b/pkgs/development/libraries/log4c/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "log4c";
+  version = "1.2.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/log4c/${pname}-${version}.tar.gz";
+    sha256 = "1sj8xpgfmw7ncxf91a8as3avapdxynxzdysjm07w8b7mj80h54ar";
+  };
+
+  hardeningDisable = [ "format" ];
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A logging framework for C patterned after Apache log4j";
+    longDescription = ''
+      Log4c is a library of C for flexible logging to files, syslog and other
+      destinations. It is modeled after the Log for Java library .
+    '';
+    homepage = "http://log4c.sourceforge.net/";
+    license = licenses.lgpl21Plus;
+    maintainers = [ maintainers.wucke13 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c81f5aed3c76..5899839b1657 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14292,6 +14292,8 @@ in
 
   live555 = callPackage ../development/libraries/live555 { };
 
+  log4c = callPackage ../development/libraries/log4c { };
+  
   log4cpp = callPackage ../development/libraries/log4cpp { };
 
   log4cxx = callPackage ../development/libraries/log4cxx { };
