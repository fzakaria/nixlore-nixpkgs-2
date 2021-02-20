From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cataclysm-dda: fix missing version for stdenv.mkDerivation
Date: Sat, 20 Feb 2021 12:53:20 +0000
Message-ID: <113774.patch.1425a8e8d5c0@nixpkgs.nixlore.dev>
In-Reply-To: <113774@nixpkgs.nixlore.dev>
References: <113774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113774/commits/1425a8e8d5c0052a0fbca18adc2b8ea4c39b68e7
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/common.nix | 1 +
 pkgs/games/cataclysm-dda/stable.nix | 4 +---
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index d975a60c1fd9..02d7a18ace3b 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -36,6 +36,7 @@ in
 
 stdenv.mkDerivation {
   pname = "cataclysm-dda";
+  version = "0.E-3";
 
   nativeBuildInputs = [ pkg-config ];
 
diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
index 4210a2166946..f0961cd7058d 100644
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ b/pkgs/games/cataclysm-dda/stable.nix
@@ -10,12 +10,10 @@ let
   };
 
   self = common.overrideAttrs (common: rec {
-    version = "0.E-3";
-
     src = fetchFromGitHub {
       owner = "CleverRaven";
       repo = "Cataclysm-DDA";
-      rev = version;
+      rev = common.version;
       sha256 = "qhHtsm5cM0ct/7qXev0SiLInO2jqs2odxhWndLfRDIE=";
     };
 
