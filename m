From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.tensorflow: set LIBTOOL on darwin only
Date: Thu, 01 Dec 2022 01:20:04 +0000
Message-ID: <203845.patch.056309a46a28@nixpkgs.nixlore.dev>
In-Reply-To: <203845@nixpkgs.nixlore.dev>
References: <203845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203845/commits/056309a46a28b0445136b53d3e1a522a1d943444
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin 245573+veprbl@users.noreply.github.com
(cherry picked from commit ef693e09b9702560e37b3bd5abb23d397d39d1a9)
---
 pkgs/development/python-modules/tensorflow/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 4941f4e54a66..3dfb014df847 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -236,8 +236,7 @@ let
     # arbitrarily set to the current latest bazel version, overly careful
     TF_IGNORE_MAX_BAZEL_VERSION = true;
 
-    # aarch64-darwin needs this env set
-    LIBTOOL = "${cctools}/bin/libtool";
+    LIBTOOL = lib.optionalString stdenv.isDarwin "${cctools}/bin/libtool";
 
     # Take as many libraries from the system as possible. Keep in sync with
     # list of valid syslibs in
