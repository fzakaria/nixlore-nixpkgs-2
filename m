From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildah: prefer to build wrapper locally
Date: Sat, 13 Feb 2021 22:00:15 +0000
Message-ID: <113048.patch.81ccf17291ac@nixpkgs.nixlore.dev>
In-Reply-To: <113048@nixpkgs.nixlore.dev>
References: <113048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113048/commits/81ccf17291acb0659f372aaac21a267acc1db92b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as 9c9828260989fa4f3d1211a48f1db1e4d65dbf18
---
 pkgs/development/tools/buildah/wrapper.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/buildah/wrapper.nix b/pkgs/development/tools/buildah/wrapper.nix
index dfa465cfdea7..a31dece7df5e 100644
--- a/pkgs/development/tools/buildah/wrapper.nix
+++ b/pkgs/development/tools/buildah/wrapper.nix
@@ -17,6 +17,8 @@
 let
   buildah = buildah-unwrapped;
 
+  preferLocalBuild = true;
+
   binPath = lib.makeBinPath ([
     runc
     crun
