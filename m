From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: fix seccomp directory on aarch64
Date: Sat, 16 Jul 2022 14:41:06 +0000
Message-ID: <181735.patch.9587d1b66679@nixpkgs.nixlore.dev>
In-Reply-To: <181735@nixpkgs.nixlore.dev>
References: <181735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181735/commits/9587d1b666793d1ccbcf85e8bacba09f66dc3c9f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"arm" is for 32-bit ARM.  (Which I don't think is even still
supported, but it's still present.)
---
 pkgs/applications/virtualization/crosvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
index 2afbe123b55b..0b3f3650abef 100644
--- a/pkgs/applications/virtualization/crosvm/default.nix
+++ b/pkgs/applications/virtualization/crosvm/default.nix
@@ -8,7 +8,7 @@ let
   upstreamInfo = with builtins; fromJSON (readFile ./upstream-info.json);
 
   arch = with stdenv.hostPlatform;
-    if isAarch64 then "arm"
+    if isAarch64 then "aarch64"
     else if isx86_64 then "x86_64"
     else throw "no seccomp policy files available for host platform";
 
