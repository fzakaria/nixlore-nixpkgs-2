From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] borgbackup: move manpages into man output
Date: Sat, 20 Aug 2022 20:40:17 +0000
Message-ID: <187638.patch.237f49730588@nixpkgs.nixlore.dev>
In-Reply-To: <187638@nixpkgs.nixlore.dev>
References: <187638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187638/commits/237f49730588ac7dbd2606b776d3841b741f9f95
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By creating the man output the multiple-outputs hook will automatically
move manpages in the correct path into it.
---
 pkgs/tools/backup/borgbackup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index 300c382beff1..3eb3944a7c11 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -119,7 +119,7 @@ python3.pkgs.buildPythonApplication rec {
     inherit (nixosTests) borgbackup;
   };
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" "man" ];
 
   meta = with lib; {
     description = "Deduplicating archiver with compression and encryption";
