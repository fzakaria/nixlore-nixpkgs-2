From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/41] fix koreader RPATH handling
Date: Mon, 20 Jun 2022 12:26:04 +0000
Message-ID: <178320.patch.948a0cf3082f@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/948a0cf3082f20a550c5b993072df5fc46ca7893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index a10b4480321f..ee2ad4f3c6da 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -117,6 +117,18 @@ in stdenv.mkDerivation {
       base/thirdparty/glib/build/git_checkout/glib/gio/tests/gengiotypefuncs.py \
       base/thirdparty/glib/build/git_checkout/glib/gio/gdbus-2.0/codegen/gdbus-codegen.in \
       ; do substituteInPlace $A --replace /usr/bin/env ${coreutils}/bin/env; done
+
+    substituteInPlace \
+      base/Makefile.defs \
+      --replace \
+        -Wl,-rpath,\'\$\$ORIGIN\' \
+        -Wl,-rpath,\'$out/lib/koreader/libs/\'
+
+    substituteInPlace \
+      base/Makefile.defs \
+      --replace \
+        -Wl,-rpath,\'\$\(ORIGIN_CMAKE_TO_AUTOCFG\)\' \
+        -Wl,-rpath,\'$out/lib/koreader/libs/\'
     '';
 
   patches = [
