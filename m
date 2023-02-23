From: "Jared Beller" <jbellerb@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pounce-extra: init at 3.1
Date: Thu, 23 Feb 2023 20:17:54 +0000
Message-ID: <217898.patch.ecf10db8654b@nixpkgs.nixlore.dev>
In-Reply-To: <217898@nixpkgs.nixlore.dev>
References: <217898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217898/commits/ecf10db8654b5efb6056a3e6cb0e5d505745faa2
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pounce/default.nix | 58 ++++++++++++++++++++++++---------
 pkgs/top-level/all-packages.nix |  3 +-
 2 files changed, 45 insertions(+), 16 deletions(-)

diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
index 7ad43825b151..9991213d3221 100644
--- a/pkgs/servers/pounce/default.nix
+++ b/pkgs/servers/pounce/default.nix
@@ -1,7 +1,6 @@
-{ lib, stdenv, libressl, fetchzip, pkg-config, libxcrypt }:
+{ lib, stdenv, fetchzip, curl, libressl, libxcrypt, pkg-config, sqlite }:
 
-stdenv.mkDerivation rec {
-  pname = "pounce";
+let
   version = "3.1";
 
   src = fetchzip {
@@ -9,21 +8,50 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-6PGiaU5sOwqO4V2PKJgIi3kI2jXsBOldEH51D7Sx9tg=";
   };
 
-  buildInputs = [ libressl libxcrypt ];
+  common = { pname, buildInputs, postConfigure ? null, meta ? null }:
+    stdenv.mkDerivation {
+      inherit pname version src buildInputs postConfigure meta;
 
-  nativeBuildInputs = [ pkg-config ];
+      nativeBuildInputs = [ pkg-config ];
 
-  buildFlags = [ "all" ];
+      buildFlags = [ "all" ];
+      makeFlags = [
+        "PREFIX=$(out)"
+      ];
+    };
 
-  makeFlags = [
-    "PREFIX=$(out)"
-  ];
+in {
+  pounce = common {
+    pname = "pounce";
 
-  meta = with lib; {
-    homepage = "https://code.causal.agency/june/pounce";
-    description = "Simple multi-client TLS-only IRC bouncer";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ edef ];
+    buildInputs = [ libressl libxcrypt ];
+
+    meta = with lib; {
+      homepage = "https://git.causal.agency/pounce/about/";
+      description = "Simple, multi-client, TLS-only IRC bouncer";
+      license = licenses.gpl3Plus;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ edef ];
+    };
+  };
+
+  pounce-extra = common {
+    pname = "pounce-extra";
+
+    buildInputs = [ curl.dev libressl sqlite.dev ];
+
+    # Pounce's configure script currently doesn't provide a way to only build
+    # extras so we have to do this instead.
+    postConfigure = ''
+      echo "BINS = pounce-notify pounce-palaver" >> config.mk
+    '';
+
+    meta = with lib; {
+      homepage = "https://git.causal.agency/pounce/about/";
+      description = "Special-purpose clients for extending the Pounce IRC bouncer";
+      license = licenses.gpl3Plus;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ jbellerb ];
+    };
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b603a93b1a1..f2de2859f426 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38079,7 +38079,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
 
-  pounce = callPackage ../servers/pounce { };
+  inherit (callPackage ../servers/pounce { })
+    pounce pounce-extra;
 
   pt = callPackage ../applications/misc/pt { };
 
