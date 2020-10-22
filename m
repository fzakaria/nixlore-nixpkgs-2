From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: mkRemovedOptionModule: warning instead of error
Date: Thu, 22 Oct 2020 18:08:52 +0000
Message-ID: <101408.patch.005aef154322@nixpkgs.nixlore.dev>
In-Reply-To: <101408@nixpkgs.nixlore.dev>
References: <101408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101408/commits/005aef154322e98f1200e99b25b93e5389b76886
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index df3a2ad17e5f..99328de95015 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -732,14 +732,12 @@ rec {
         visible = false;
         apply = x: throw "The option `${showOption optionName}' can no longer be used since it's been removed. ${replacementInstructions}";
       });
-      config.assertions =
-        let opt = getAttrFromPath optionName options; in [{
-          assertion = !opt.isDefined;
-          message = ''
+      config.warnings =
+        let opt = getAttrFromPath optionName options; in
+        optional opt.isDefined ''
             The option definition `${showOption optionName}' in ${showFiles opt.files} no longer has any effect; please remove it.
             ${replacementInstructions}
-          '';
-        }];
+        '';
     };
 
   /* Return a module that causes a warning to be shown if the
