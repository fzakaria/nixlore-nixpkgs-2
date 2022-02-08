From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] thc-hydra: drop unnecessary patch
Date: Tue, 08 Feb 2022 07:30:44 +0000
Message-ID: <158563.patch.4be5270ad35c@nixpkgs.nixlore.dev>
In-Reply-To: <158563@nixpkgs.nixlore.dev>
References: <158563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158563/commits/4be5270ad35cbad1cc27c1aa91f8ff7efc7c2b26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed upstream for v9.3
---
 pkgs/tools/security/thc-hydra/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/security/thc-hydra/default.nix b/pkgs/tools/security/thc-hydra/default.nix
index 6143dc799c95..8886bf17bb9c 100644
--- a/pkgs/tools/security/thc-hydra/default.nix
+++ b/pkgs/tools/security/thc-hydra/default.nix
@@ -12,10 +12,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-SzbaU52IXw5+ztN/GKD6Ki6/cx2icoZEzLHBu/J8sk0=";
   };
 
-  patches = lib.optionals stdenv.isDarwin [
-    ./darwin-remove-ldflag.patch
-  ];
-
   postPatch = let
     makeDirs = output: subDir: lib.concatStringsSep " " (map (path: lib.getOutput output path + "/" + subDir) buildInputs);
   in ''
