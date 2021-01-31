From: "Fritz Otlinghaus" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/vsftpd: add userlist type
Date: Sun, 31 Jan 2021 11:29:04 +0000
Message-ID: <111441.patch.bd9570a97867@nixpkgs.nixlore.dev>
In-Reply-To: <111441@nixpkgs.nixlore.dev>
References: <111441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111441/commits/bd9570a978671b770ea310b97b7c19ec7ebc44bf
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/vsftpd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/vsftpd.nix b/nixos/modules/services/networking/vsftpd.nix
index 710c2d9ca17b..5bb900870087 100644
--- a/nixos/modules/services/networking/vsftpd.nix
+++ b/nixos/modules/services/networking/vsftpd.nix
@@ -152,6 +152,7 @@ in
       enable = mkEnableOption "vsftpd";
 
       userlist = mkOption {
+        type = types.listOf types.str;
         default = [];
         description = "See <option>userlistFile</option>.";
       };
