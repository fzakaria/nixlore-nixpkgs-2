From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fix for NixOS
Date: Sat, 28 Nov 2020 14:47:00 +0000
Message-ID: <105233.patch.fe3c4f178e15@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233/commits/fe3c4f178e1587cdd42924b1b29858d600d9c2bb
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a3bb0113f02..fdebb812e6a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8575,7 +8575,9 @@ in
 
   any-nix-shell = callPackage ../shells/any-nix-shell { };
 
-  burning-oil = pkgs.runCommand "bash-oil" {} ''
+  burning-oil = pkgs.runCommand "bash-oil" {
+    passthru.shellPath = "/bin/bash";
+  } ''
     mkdir -p $out/bin
     ln -s ${oil}/bin/osh $out/bin/sh
     ln -s ${oil}/bin/osh $out/bin/bash
