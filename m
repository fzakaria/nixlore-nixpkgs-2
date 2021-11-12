From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] curl: add psl support
Date: Fri, 12 Nov 2021 10:40:14 +0000
Message-ID: <145610.patch.1e4864e29574@nixpkgs.nixlore.dev>
In-Reply-To: <145610@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610/commits/1e4864e29574992c4e51af7eafe8dc65f8181c3d
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix        | 1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 3322165634bf..c71e9823b21f 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -22,6 +22,7 @@
 , c-aresSupport ? false, c-ares ? null
 , brotliSupport ? false, brotli ? null
 , rtmpSupport ? false, rtmpdump ? null
+, pslSupport ? false, libpsl ? null
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -46,6 +47,7 @@ assert brotliSupport -> brotli != null;
 assert gsaslSupport -> gsasl != null;
 assert gssSupport -> libkrb5 != null;
 assert rtmpSupport -> rtmpdump !=null;
+assert pslSupport -> libpsl !=null;
 
 stdenv.mkDerivation rec {
   pname = "curl";
@@ -89,7 +91,8 @@ stdenv.mkDerivation rec {
     optional wolfsslSupport wolfssl ++
     optional scpSupport libssh2 ++
     optional brotliSupport brotli ++
-    optional rtmpSupport rtmpdump;
+    optional rtmpSupport rtmpdump ++
+    optional pslSupport libpsl;
 
   # for the second line see https://curl.haxx.se/mail/tracker-2014-03/0087.html
   preConfigure = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d94b57e4b3c..a85f522e7973 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4402,6 +4402,7 @@ with pkgs;
     ldapSupport = true;
     gsaslSupport = true;
     rtmpSupport = true;
+    pslSupport = true;
   };
 
   curl = curlMinimal.override ({
