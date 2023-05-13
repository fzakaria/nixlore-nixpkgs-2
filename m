From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udp2raw: build with cmake
Date: Sat, 13 May 2023 04:42:27 +0000
Message-ID: <231599.patch.4c1b3e16df91@nixpkgs.nixlore.dev>
In-Reply-To: <231599@nixpkgs.nixlore.dev>
References: <231599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231599/commits/4c1b3e16df91e616e4bbb4cf34d8996e9e4fc052
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/udp2raw/default.nix | 30 +++++++++++++++--------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/networking/udp2raw/default.nix b/pkgs/tools/networking/udp2raw/default.nix
index 1bb063925236..7bbba969ef1a 100644
--- a/pkgs/tools/networking/udp2raw/default.nix
+++ b/pkgs/tools/networking/udp2raw/default.nix
@@ -1,6 +1,8 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
+, cmake
 , makeWrapper
 , iptables
 }:
@@ -16,18 +18,26 @@ stdenv.mkDerivation rec {
     hash = "sha256-mchSaqw6sOJ7+dydCM8juP7QMOVUrPL4MFA79Rvyjdo=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
-  makeFlags = [ "dynamic" ];
-
-  installPhase = ''
-    runHook preInstall
+  patches = [
+    # Add install target to CMakeLists.txt
+    # https://github.com/wangyu-/udp2raw/pull/469
+    (fetchpatch {
+      url = "https://github.com/wangyu-/udp2raw/commit/4559e6d47bb69fda0fbd3fb4b7d04ddb1cf5e2ae.patch";
+      hash = "sha256-2csZdXmMW89tjXhN5QIK0rnMSXlFjLvwGnmieeKRX90=";
+    })
+  ];
+
+  postPatch = ''
+    echo 'const char *gitversion = "${version}";' > git_version.h
+  '';
 
-    mkdir -p $out/bin
-    cp udp2raw_dynamic $out/bin/udp2raw
-    wrapProgram $out/bin/udp2raw --prefix PATH : "${lib.makeBinPath [ iptables ]}"
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
 
-    runHook postInstall
+  postInstall = ''
+    wrapProgram "$out/bin/udp2raw" --prefix PATH : "${lib.makeBinPath [ iptables ]}"
   '';
 
   meta = with lib; {
