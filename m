From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] pkgs/ovftool: add version to path of internal unpacker
Date: Thu, 12 Aug 2021 06:40:18 +0000
Message-ID: <133591.patch.259aaf066eaa@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/259aaf066eaa3e0b2fd38cb9a866e9a2039beec7
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this doesn't show up in the final derivation, it makes it more
obvious why the store path was created if you run across it in GC or
whatever
---
 pkgs/tools/virtualization/ovftool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
index cc4af17b47d0..a75f167199d9 100644
--- a/pkgs/tools/virtualization/ovftool/default.nix
+++ b/pkgs/tools/virtualization/ovftool/default.nix
@@ -8,7 +8,7 @@ let
 
   # FHS environment required to unpack ovftool on x86.
   ovftoolX86Unpacker = buildFHSUserEnv rec {
-    name = "ovftool-unpacker";
+    name = "ovftool-unpacker-${version}";
     targetPkgs = pkgs: [ pkgs.bash ];
     multiPkgs = targetPkgs;
     runScript = "bash";
