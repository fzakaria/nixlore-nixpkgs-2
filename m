From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bmake: test musl build
Date: Fri, 25 Jun 2021 16:47:48 +0000
Message-ID: <128118.patch.82b641956273@nixpkgs.nixlore.dev>
In-Reply-To: <128118@nixpkgs.nixlore.dev>
References: <128118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128118/commits/82b6419562731a3862ad3132e675692e2d41b8ad
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we do some additional patching to make it work with musl, we
should also test that, so we can _keep_ it working.
---
 pkgs/development/tools/build-managers/bmake/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bmake/default.nix b/pkgs/development/tools/build-managers/bmake/default.nix
index 56e62ad99a93..11bc58897023 100644
--- a/pkgs/development/tools/build-managers/bmake/default.nix
+++ b/pkgs/development/tools/build-managers/bmake/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, fetchpatch
 , getopt, tzdata
+, pkgsMusl # for passthru.tests
 }:
 
 stdenv.mkDerivation rec {
@@ -79,6 +80,10 @@ stdenv.mkDerivation rec {
 
   setupHook = ./setup-hook.sh;
 
+  passthru.tests = {
+    bmakeMusl = pkgsMusl.bmake;
+  };
+
   meta = with lib; {
     description = "Portable version of NetBSD 'make'";
     homepage    = "http://www.crufty.net/help/sjg/bmake.html";
