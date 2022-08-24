From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] borgbackup: move manpages into man output
Date: Wed, 24 Aug 2022 20:30:44 +0000
Message-ID: <188219.patch.744963c24aa1@nixpkgs.nixlore.dev>
In-Reply-To: <188219@nixpkgs.nixlore.dev>
References: <188219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188219/commits/744963c24aa1121e461aa6f0a64184905916ae0b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By creating the man output the multiple-outputs hook will automatically
move manpages in the correct path into it.
---
 pkgs/tools/backup/borgbackup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index 3b3bbd04d542..7ffca4203bbc 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -120,7 +120,7 @@ python3.pkgs.buildPythonApplication rec {
     inherit (nixosTests) borgbackup;
   };
 
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" "doc" "man" ];
 
   meta = with lib; {
     description = "Deduplicating archiver with compression and encryption";
