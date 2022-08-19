From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/lightdm: make lightdm user shell bash"
Date: Fri, 19 Aug 2022 15:43:58 +0000
Message-ID: <187466.patch.c52f565d3a21@nixpkgs.nixlore.dev>
In-Reply-To: <187466@nixpkgs.nixlore.dev>
References: <187466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187466/commits/c52f565d3a211efc476db5ab6f78d135a5482b27
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c134f6443a6a595b665f749fb79df8cd2519c029.
Pantheon is using GSD 3.38 nowadays, closes #101568
---
 nixos/modules/services/x11/display-managers/lightdm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 2d1ae0ed0a36..605fd5eb4d68 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -310,7 +310,6 @@ in
       home = "/var/lib/lightdm";
       group = "lightdm";
       uid = config.ids.uids.lightdm;
-      shell = pkgs.bash;
     };
 
     systemd.tmpfiles.rules = [
