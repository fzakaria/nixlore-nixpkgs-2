From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] urbit: refactor ca-bundle derivation
Date: Sat, 31 Dec 2022 11:16:56 +0000
Message-ID: <208483.patch.a397b9e8e0b5@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/a397b9e8e0b5620c2797faad92b75485bdb4d0c3
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/ca-bundle.nix | 27 +++++----------------------
 1 file changed, 5 insertions(+), 22 deletions(-)

diff --git a/pkgs/misc/urbit/ca-bundle.nix b/pkgs/misc/urbit/ca-bundle.nix
index ddef1fb3e5cb..01b65077beb5 100644
--- a/pkgs/misc/urbit/ca-bundle.nix
+++ b/pkgs/misc/urbit/ca-bundle.nix
@@ -1,29 +1,12 @@
-{ stdenvNoCC, xxd, cacert }:
-
-stdenvNoCC.mkDerivation {
-  name = "ca-bundle";
-
-  nativeBuildInputs = [ cacert xxd ];
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    set -euo pipefail
-
-    if ! [ -f "$SSL_CERT_FILE" ]; then
-      header "$SSL_CERT_FILE doesn't exist"
-      exit 1
-    fi
+{ runCommandLocal, xxd, cacert }:
 
+runCommandLocal "ca-bundle" {} ''
     mkdir include
 
-    cat $SSL_CERT_FILE > include/ca-bundle.crt
-    xxd -i include/ca-bundle.crt > ca-bundle.h
+    cat ${cacert}/etc/ssl/certs/ca-bundle.crt > include/ca-bundle.crt
+    ${xxd}/bin/xxd -i include/ca-bundle.crt > ca-bundle.h
 
     mkdir -p $out/include
 
     mv ca-bundle.h $out/include
-  '';
-
-  preferLocalBuild = true;
-}
+  ''
