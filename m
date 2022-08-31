From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] zynaddsubfx: separate doc output
Date: Wed, 31 Aug 2022 08:36:14 +0000
Message-ID: <189089.patch.49d61a91f870@nixpkgs.nixlore.dev>
In-Reply-To: <189089@nixpkgs.nixlore.dev>
References: <189089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189089/commits/49d61a91f8709e08b05be6b41d79a63652a58714
X-GitHub-Login: atanhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b44e6010db36f0213bb422da67daec9dae90308)
---
 pkgs/applications/audio/zynaddsubfx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
index 9b09040fc8ce..1e79db8bf679 100644
--- a/pkgs/applications/audio/zynaddsubfx/default.nix
+++ b/pkgs/applications/audio/zynaddsubfx/default.nix
@@ -63,6 +63,8 @@ in stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  outputs = [ "out" "doc" ];
+
   postPatch = ''
     substituteInPlace src/Misc/Config.cpp --replace /usr $out
   '';
