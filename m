From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyproxy: add patch for CVE-2022-40468
Date: Thu, 22 Sep 2022 22:24:54 +0000
Message-ID: <192494.patch.b11d6bafbe71@nixpkgs.nixlore.dev>
In-Reply-To: <192494@nixpkgs.nixlore.dev>
References: <192494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192494/commits/b11d6bafbe7142e318f01934578df9bede959a0d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32f4104b6610d31a17cc06f71a88bc27a677f538)
---
 pkgs/tools/networking/tinyproxy/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tinyproxy/default.nix b/pkgs/tools/networking/tinyproxy/default.nix
index b382aeaf7428..ce0e1c6c10fa 100644
--- a/pkgs/tools/networking/tinyproxy/default.nix
+++ b/pkgs/tools/networking/tinyproxy/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, perl, withDebug ? false }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, autoreconfHook
+, perl
+, withDebug ? false
+}:
 
 stdenv.mkDerivation rec {
   pname = "tinyproxy";
@@ -11,6 +18,14 @@ stdenv.mkDerivation rec {
     owner = "tinyproxy";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2022-40468.patch";
+      url = "https://github.com/tinyproxy/tinyproxy/commit/3764b8551463b900b5b4e3ec0cd9bb9182191cb7.patch";
+      sha256 = "sha256-P0c4mUK227ld3703ss5MQhi8Vo2QVTCVXhKmc9fcufk=";
+    })
+  ];
+
   # perl is needed for man page generation.
   nativeBuildInputs = [ autoreconfHook perl ];
 
