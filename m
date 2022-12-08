From: "=" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitlab: workaround: remove attr_encrypted gem from rubyEnv
Date: Thu, 08 Dec 2022 04:31:27 +0000
Message-ID: <205102.patch.2cdb12b358f5@nixpkgs.nixlore.dev>
In-Reply-To: <205102@nixpkgs.nixlore.dev>
References: <205102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205102/commits/2cdb12b358f5c8de83622b0ba16aa5b2f1b78e97
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitlab/rubyEnv/gemset.nix             | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
index 8338a10cbe02..69ac4830afce 100644
--- a/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
+++ b/pkgs/applications/version-management/gitlab/rubyEnv/gemset.nix
@@ -290,9 +290,6 @@
     };
     version = "0.2.0";
   };
-  attr_encrypted = {
-    dependencies = ["encryptor"];
-  };
   attr_required = {
     groups = ["default"];
     platforms = [];
@@ -1096,7 +1093,7 @@
     version = "4.8.1";
   };
   devise-two-factor = {
-    dependencies = ["activesupport" "attr_encrypted" "devise" "railties" "rotp"];
+    dependencies = ["activesupport" "devise" "railties" "rotp"];
     groups = ["default"];
     platforms = [];
     source = {
