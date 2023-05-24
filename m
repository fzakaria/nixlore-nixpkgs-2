From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miopen: build on big-parallel
Date: Wed, 24 May 2023 19:09:13 +0000
Message-ID: <233864.patch.428680da2426@nixpkgs.nixlore.dev>
In-Reply-To: <233864@nixpkgs.nixlore.dev>
References: <233864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233864/commits/428680da2426920ab7313bc0b9d1c23d98a3c600
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

miopen occasionally times out on hydra because it takes too long
---
 pkgs/development/libraries/miopen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/miopen/default.nix b/pkgs/development/libraries/miopen/default.nix
index b11477145ab4..1b24d8bfec73 100644
--- a/pkgs/development/libraries/miopen/default.nix
+++ b/pkgs/development/libraries/miopen/default.nix
@@ -171,6 +171,8 @@ in stdenv.mkDerivation (finalAttrs: {
     ln -s ${kdbs.gfx1030_36} $out/share/miopen/db/gfx1030_40.kdb
   '';
 
+  requiredSystemFeatures = [ "big-parallel" ];
+
   passthru.updateScript = rocmUpdateScript {
     name = finalAttrs.pname;
     owner = finalAttrs.src.owner;
