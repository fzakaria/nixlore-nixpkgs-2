From: "Baitinq" <manuelpalenzuelamerino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitolite: add 'description' module option
Date: Mon, 10 Oct 2022 21:13:45 +0000
Message-ID: <195418.patch.01faaeb4bdb9@nixpkgs.nixlore.dev>
In-Reply-To: <195418@nixpkgs.nixlore.dev>
References: <195418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195418/commits/01faaeb4bdb9e7952093f3699f2f4b1b36a811cd
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option allows for the customization of the description of the
created gitolite user.

An example of this being useful is for the integration of gitolite with
cgit, which itself uses the gitolite user's description as the author of
the git repo displayed in its generated site.
---
 nixos/modules/services/misc/gitolite.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
index 88b9ac4a0a33..012abda2d76f 100644
--- a/nixos/modules/services/misc/gitolite.nix
+++ b/nixos/modules/services/misc/gitolite.nix
@@ -101,6 +101,14 @@ in
         '';
       };
 
+      description = mkOption {
+        type = types.str;
+        default = "Gitolite user";
+        description = lib.mdDoc ''
+          Gitolite user account's description.
+        '';
+      };
+
       group = mkOption {
         type = types.str;
         default = "gitolite";
@@ -145,7 +153,7 @@ in
     '';
 
     users.users.${cfg.user} = {
-      description     = "Gitolite user";
+      description     = cfg.description;
       home            = cfg.dataDir;
       uid             = config.ids.uids.gitolite;
       group           = cfg.group;
