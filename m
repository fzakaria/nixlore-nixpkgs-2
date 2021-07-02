From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nodejs-15_x: remove expression
Date: Fri, 02 Jul 2021 23:47:27 +0000
Message-ID: <129053.patch.5225ed8b954e@nixpkgs.nixlore.dev>
In-Reply-To: <129053@nixpkgs.nixlore.dev>
References: <129053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129053/commits/5225ed8b954e18907d5b20414ff10e1fdeee5ecd
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node.js 15 has reached EOL on June 1, 2021.

(cherry picked from commit fd918d34bdbe94797afd6ca10cd4d578acce7943)
---
 pkgs/development/web/nodejs/v15.nix | 13 -------------
 1 file changed, 13 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/v15.nix

diff --git a/pkgs/development/web/nodejs/v15.nix b/pkgs/development/web/nodejs/v15.nix
deleted file mode 100644
index e6903098b302..000000000000
--- a/pkgs/development/web/nodejs/v15.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ callPackage, icu68, python3, enableNpm ? true }:
-
-let
-  buildNodejs = callPackage ./nodejs.nix {
-    icu = icu68;
-    python = python3;
-  };
-in
-  buildNodejs {
-    inherit enableNpm;
-    version = "15.14.0";
-    sha256 = "0vm6jdazqjd1plqsgngzvjrafv2d3mdahk6il4ray02gx97dq8l1";
-  }
