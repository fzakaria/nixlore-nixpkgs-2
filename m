From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remind: remove not required assert
Date: Tue, 13 Apr 2021 13:49:41 +0000
Message-ID: <119335.patch.98fdab6aeebd@nixpkgs.nixlore.dev>
In-Reply-To: <119335@nixpkgs.nixlore.dev>
References: <119335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119335/commits/98fdab6aeebdca72d689731d3628a657728aadd9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/remind/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/misc/remind/default.nix b/pkgs/tools/misc/remind/default.nix
index 7b6e3ca14233..293cc136c8c8 100644
--- a/pkgs/tools/misc/remind/default.nix
+++ b/pkgs/tools/misc/remind/default.nix
@@ -7,10 +7,6 @@
 , tkremind ? true
 }:
 
-assert tkremind -> tk != null;
-assert tkremind -> tcllib != null;
-assert tkremind -> makeWrapper != null;
-
 let
   inherit (lib) optional optionalString;
   tclLibraries = lib.optionals tkremind [ tcllib tk ];
