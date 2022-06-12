From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixUnstable: switch to the latest release
Date: Sun, 12 Jun 2022 08:51:41 +0000
Message-ID: <177377.patch.0436580cf1c9@nixpkgs.nixlore.dev>
In-Reply-To: <177377@nixpkgs.nixlore.dev>
References: <177377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177377/commits/0436580cf1c96c393e1adc0caa6d6b9e58aaf404
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master we did this in f888642ec6996 in PR #175603,
but on stable nixpkgs we surely don't want to advance nixStable.
---
 pkgs/tools/package-management/nix/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 64c9dcc577ea..4b810f188e50 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -90,18 +90,7 @@ in lib.makeExtensible (self: {
     version = "2.9.1";
     sha256 = "sha256-qNL3lQPBsnStkru3j1ajN/H+knXI+X3dku8/dBfSw3g=";
   };
+  unstable = self.nix_2_9;
 
-  stable = self.nix_2_8;
-
-  # remember to backport updates to the stable branch!
-  unstable = lib.lowPrio (common rec {
-    version = "2.9";
-    suffix = "pre20220610_${lib.substring 0 7 src.rev}";
-    src = fetchFromGitHub {
-      owner = "NixOS";
-      repo = "nix";
-      rev = "45ebaab66594692035f028796200a6db2b1fedaf";
-      sha256 = "sha256-82M5jKdGUxQBfYj+8nK2SvfVv4Uo0YrPxiuWV/fnvtI=";
-    };
-  });
+  stable = self.nix_2_8; # fixed for release-22.05
 })
