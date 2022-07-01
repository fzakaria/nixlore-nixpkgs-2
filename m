From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] netdata: update build configuration for withCloud option
Date: Fri, 01 Jul 2022 22:45:43 +0000
Message-ID: <179848.patch.2274517253c3@nixpkgs.nixlore.dev>
In-Reply-To: <179848@nixpkgs.nixlore.dev>
References: <179848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179848/commits/2274517253c3fafd79bfa70fc9957ca208577f90
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 31eb2a656226..23dfd872ffd4 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -30,14 +30,14 @@ in stdenv.mkDerivation rec {
   strictDeps = true;
 
   nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper protobuf ];
-  buildInputs = [ curl.dev zlib.dev protobuf libuv ]
+  buildInputs = [ curl.dev zlib.dev libuv ]
     ++ optionals stdenv.isDarwin [ CoreFoundation IOKit libossp_uuid ]
     ++ optionals (!stdenv.isDarwin) [ libcap.dev libuuid.dev ]
     ++ optionals withCups [ cups ]
     ++ optionals withDBengine [ judy lz4.dev ]
     ++ optionals withIpmi [ freeipmi ]
     ++ optionals withNetfilter [ libmnl libnetfilter_acct ]
-    ++ optionals withCloud [ json_c ]
+    ++ optionals withCloud [ json_c protobuf ]
     ++ optionals withSsl [ openssl.dev ];
 
   patches = [
@@ -94,9 +94,8 @@ in stdenv.mkDerivation rec {
     "--disable-ebpf"
   ] ++ optional (!withDBengine) [
     "--disable-dbengine"
-  ] ++ optionals withCloud [
-    "--enable-cloud"
-    "--with-aclk-ng"
+  ] ++ optional (!withCloud) [
+    "--disable-cloud"
   ];
 
   postFixup = ''
