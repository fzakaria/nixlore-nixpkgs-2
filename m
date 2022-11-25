From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxyHTTP3: add http/3 support
Date: Fri, 25 Nov 2022 21:46:52 +0000
Message-ID: <202922.patch.fe0c73d5d75f@nixpkgs.nixlore.dev>
In-Reply-To: <202922@nixpkgs.nixlore.dev>
References: <202922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202922/commits/fe0c73d5d75fced50def0812658b1e0d3cd7fa22
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Analogous to curlHTTP3, default to openssl for haproxy and provide
haproxyHTTP3 for quic support.
---
 pkgs/tools/networking/haproxy/default.nix | 3 +++
 pkgs/top-level/all-packages.nix           | 5 +++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/tools/networking/haproxy/default.nix b/pkgs/tools/networking/haproxy/default.nix
index 6ac8dfb04ef6..6041386bf9d5 100644
--- a/pkgs/tools/networking/haproxy/default.nix
+++ b/pkgs/tools/networking/haproxy/default.nix
@@ -1,6 +1,7 @@
 { useLua ? true
 , usePcre ? true
 , withPrometheusExporter ? true
+, http3Support ? false
 , stdenv
 , lib
 , fetchurl
@@ -42,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildFlags = [
     "USE_OPENSSL=yes"
     "USE_ZLIB=yes"
+  ] ++ lib.optionals http3Support [
+    "USE_QUIC=yes"
   ] ++ lib.optionals usePcre [
     "USE_PCRE=yes"
     "USE_PCRE_JIT=yes"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf4c27b27168..be86c41542e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9053,6 +9053,11 @@ with pkgs;
 
   haproxy = callPackage ../tools/networking/haproxy { };
 
+  haproxyHTTP3 = haproxy.override {
+    openssl = quictls;
+    http3Support = true;
+  };
+
   hackertyper = callPackage ../tools/misc/hackertyper { };
 
   hackneyed = callPackage ../data/icons/hackneyed { };
