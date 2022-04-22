From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <s@muel.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kjv: get patches from archive.org
Date: Fri, 22 Apr 2022 21:31:43 +0000
Message-ID: <169856.patch.7a33f3d009d8@nixpkgs.nixlore.dev>
In-Reply-To: <169856@nixpkgs.nixlore.dev>
References: <169856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169856/commits/7a33f3d009d8e2817958ad1c434f59435fed3d1f
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure the package can still be built if the repository is deleted.
---
 pkgs/applications/misc/kjv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
index 08a1b5a71af6..b618cc9efb50 100644
--- a/pkgs/applications/misc/kjv/default.nix
+++ b/pkgs/applications/misc/kjv/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch, readline }:
 
 let
-  patchPrefix = "https://github.com/samuelgrf/kjv/commit/";
+  patchPrefix = "https://web.archive.org/web/20220422205751/https://github.com/samuelgrf/kjv/commit/";
 
   add-apocrypha = fetchpatch {
     url = patchPrefix + "0856fa0d37b45de0d6b47d163b5ea9a0b7f2c061.patch";
