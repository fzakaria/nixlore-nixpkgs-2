From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] borgbackup: move manpages into man output
Date: Fri, 26 Aug 2022 17:55:26 +0000
Message-ID: <188410.patch.dfc3a9994091@nixpkgs.nixlore.dev>
In-Reply-To: <188410@nixpkgs.nixlore.dev>
References: <188410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188410/commits/dfc3a9994091f1a0a5712fc83b87baba2ab1ba28
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By creating the man output the multiple-outputs hook will automatically
move manpages in the correct path into it.

(cherry picked from commit 237f49730588ac7dbd2606b776d3841b741f9f95)
---
 pkgs/tools/backup/borgbackup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index a59eb6290a1e..e09b152c95b7 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -121,7 +121,7 @@ python3.pkgs.buildPythonApplication rec {
     inherit (nixosTests) borgbackup;
   };
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" "man" ];
 
   meta = with lib; {
     description = "Deduplicating archiver with compression and encryption";
