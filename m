From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redpanda: 23.1.10 -> 23.1.11
Date: Wed, 31 May 2023 17:53:32 +0000
Message-ID: <235240.patch.467f75f5828e@nixpkgs.nixlore.dev>
In-Reply-To: <235240@nixpkgs.nixlore.dev>
References: <235240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235240/commits/467f75f5828e4f6a7b1f32b2d3b6448ba13bd82c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/redpanda/default.nix | 4 ++--
 pkgs/servers/redpanda/seastar.nix | 4 ++--
 pkgs/servers/redpanda/server.nix  | 4 ++++
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/redpanda/default.nix b/pkgs/servers/redpanda/default.nix
index c11326fff2d7..9569c880e3aa 100644
--- a/pkgs/servers/redpanda/default.nix
+++ b/pkgs/servers/redpanda/default.nix
@@ -7,12 +7,12 @@
 , stdenv
 }:
 let
-  version = "23.1.10";
+  version = "23.1.11";
   src = fetchFromGitHub {
     owner = "redpanda-data";
     repo = "redpanda";
     rev = "v${version}";
-    sha256 = "sha256-OlRuJeLvnQeseIsOREt5Frz4zzVmGKQMYIZI4LsDn2U=";
+    sha256 = "sha256-YQ5VBWA2mOClFpqLY302ClF2eihjhzPsICLlsN+hYe0=";
   };
   server = callPackage ./server.nix { inherit src version; };
 in
diff --git a/pkgs/servers/redpanda/seastar.nix b/pkgs/servers/redpanda/seastar.nix
index 3c7120e6c876..ca9f6e7482da 100644
--- a/pkgs/servers/redpanda/seastar.nix
+++ b/pkgs/servers/redpanda/seastar.nix
@@ -33,8 +33,8 @@ llvmPackages_14.stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "redpanda-data";
     repo = "seastar";
-    rev = "30d3a28bde08d2228b4e560c173b89fdd94c3f05";
-    sha256 = "sha256-Xzu7AJMkvE++BGEqluod3fwMEIpDnbCczmlEad0/4v4=";
+    rev = "245e0ccfa6d58d7e0dca2b4034ce1bc43e39bdc5";
+    sha256 = "sha256-eYJ24KAuTUqaJ2CR4qcprAqQofVxoDScFr7tpbjgsdc=";
   };
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/servers/redpanda/server.nix b/pkgs/servers/redpanda/server.nix
index 9cb050eb5f45..da2801383da1 100644
--- a/pkgs/servers/redpanda/server.nix
+++ b/pkgs/servers/redpanda/server.nix
@@ -26,6 +26,8 @@
 , xxHash
 , zip
 , zstd
+, libxml2
+, re2
 }:
 let
   pname = "redpanda";
@@ -106,6 +108,8 @@ llvmPackages_14.stdenv.mkDerivation rec {
     snappy
     xxHash
     zstd
+    libxml2
+    re2
   ];
 
   meta = with lib; {
