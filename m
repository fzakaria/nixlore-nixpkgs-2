From: "Alex Wied" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tinyproxy: Remove configure flags per request
Date: Wed, 12 May 2021 19:42:46 +0000
Message-ID: <122757.patch.7b384a8d802c@nixpkgs.nixlore.dev>
In-Reply-To: <122757@nixpkgs.nixlore.dev>
References: <122757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122757/commits/7b384a8d802c54c822c301031623ebe00857e73d
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinyproxy/default.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/networking/tinyproxy/default.nix b/pkgs/tools/networking/tinyproxy/default.nix
index 0770ef32f851..9b2ad326af5b 100644
--- a/pkgs/tools/networking/tinyproxy/default.nix
+++ b/pkgs/tools/networking/tinyproxy/default.nix
@@ -1,6 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, perl, withDebug ? false
-, withXTinyProxy ? true, withFilter ? true, withUpstream ? true
-, withTransparent ? true, withReverse ? true, withManpageSupport ? true }:
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, perl, withDebug ? false }:
 
 with lib;
 stdenv.mkDerivation rec {
@@ -14,18 +12,10 @@ stdenv.mkDerivation rec {
     owner = "tinyproxy";
   };
 
-  nativeBuildInputs = [
-    autoreconfHook
-  ] ++ optionals withManpageSupport [ perl ];
+  # perl is needed for man page generation.
+  nativeBuildInputs = [ autoreconfHook perl ];
 
-  configureFlags =
-    optionals    (withDebug)           [ "--enable-debug" ]             # Enable debugging support code and methods.
-    ++ optionals (!withXTinyProxy)     [ "--disable-xtinyproxy" ]       # Compile in support for the XTinyproxy header, which is sent to any web server in your domain.
-    ++ optionals (!withFilter)         [ "--disable-filter"]            # Allows Tinyproxy to filter out certain domains and URLs.
-    ++ optionals (!withUpstream)       [ "--disable-upstream" ]         # Enable support for proxying connections through another proxy server.
-    ++ optionals (!withTransparent)    [ "--disable-transparent" ]      # Allow Tinyproxy to be used as a transparent proxy daemon.
-    ++ optionals (!withReverse)        [ "--disable-reverse" ]          # Enable reverse proxying.
-    ++ optionals (!withManpageSupport) [ "--disable-manpage_support" ]; # Enable support for building manpages.
+  configureFlags = optionals withDebug [ "--enable-debug" ]; # Enable debugging support code and methods.
 
   meta = {
     homepage = "https://tinyproxy.github.io/";
