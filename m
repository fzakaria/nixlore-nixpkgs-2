From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rPackages.nloptr: fix build
Date: Wed, 09 Feb 2022 23:47:16 +0000
Message-ID: <158840.patch.cb13e4e96d19@nixpkgs.nixlore.dev>
In-Reply-To: <158840@nixpkgs.nixlore.dev>
References: <158840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158840/commits/cb13e4e96d19b5011a8f3beb3f629a0ec379c3dc
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unnecessary to remove bundled source as it is unused during build.
---
 pkgs/development/r-modules/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index edddcf70765e..4768cf402345 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1096,12 +1096,6 @@ let
       ];
     });
 
-    nloptr = old.nloptr.overrideDerivation (attrs: {
-      # Drop bundled nlopt source code. Probably unnecessary, but I want to be
-      # sure we're using the system library, not this one.
-      preConfigure = "rm -r src/nlopt_src";
-    });
-
     V8 = old.V8.overrideDerivation (attrs: {
       postPatch = ''
         substituteInPlace configure \
