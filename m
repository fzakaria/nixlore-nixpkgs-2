From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lighttpd: link nixosTests.lighttpd to passthru.tests
Date: Tue, 26 Jul 2022 05:50:11 +0000
Message-ID: <182922.patch.3edc6643ab83@nixpkgs.nixlore.dev>
In-Reply-To: <182922@nixpkgs.nixlore.dev>
References: <182922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182922/commits/3edc6643ab83ac03cbc24bf62f10fc89082f4b06
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref. https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking

(cherry picked from commit c699f1a1d087a7e56a30152df9ea5b6baacac817)
---
 pkgs/servers/http/lighttpd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
index d0b11d9b7c16..6773c0457809 100644
--- a/pkgs/servers/http/lighttpd/default.nix
+++ b/pkgs/servers/http/lighttpd/default.nix
@@ -10,6 +10,7 @@
 , enableWebDAV ? false, sqlite, libuuid
 , enableExtendedAttrs ? false, attr
 , perl
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -80,6 +81,10 @@ stdenv.mkDerivation rec {
     rm "$out/share/lighttpd/doc/config/vhosts.d/Makefile"*
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) lighttpd;
+  };
+
   meta = with lib; {
     description = "Lightweight high-performance web server";
     homepage = "http://www.lighttpd.net/";
