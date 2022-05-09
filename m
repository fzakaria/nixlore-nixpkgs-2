From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] mathematica: use compareLists in compareVersions
Date: Mon, 09 May 2022 06:42:01 +0000
Message-ID: <172136.patch.3fc5b0ff6ac0@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136/commits/3fc5b0ff6ac065e131c43979d193f1c1639f109d
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 3643d3b0cf94..156ac34dcce7 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -28,7 +28,7 @@ let versions = callPackage ./versions.nix { };
 
     compareVersions = v1: v2:
       let f = v: map lib.toInt (lib.versions.splitVersion v.version);
-      in f v1 > f v2;
+      in lib.compareLists lib.compare (f v1) (f v2) > 0;
 
     isMatching = v1: v2:
       let n = lib.min (builtins.stringLength v1) (builtins.stringLength v2);
