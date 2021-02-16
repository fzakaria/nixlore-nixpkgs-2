From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] nixos/sourcehut: directly use ExecStart
Date: Tue, 16 Feb 2021 00:38:41 +0000
Message-ID: <113244.patch.609d7f3706b2@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/609d7f3706b2131dddd39010b02bd5f0124e495f
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/lists.nix | 9 ++++-----
 nixos/modules/services/misc/sourcehut/meta.nix  | 2 +-
 nixos/modules/services/misc/sourcehut/paste.nix | 2 +-
 nixos/modules/services/misc/sourcehut/todo.nix  | 7 +++----
 4 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/lists.nix b/nixos/modules/services/misc/sourcehut/lists.nix
index 9ca8335d648e..7b1fe9fd4630 100644
--- a/nixos/modules/services/misc/sourcehut/lists.nix
+++ b/nixos/modules/services/misc/sourcehut/lists.nix
@@ -89,7 +89,7 @@ in
 
           description = "lists.sr.ht website service";
 
-          script = "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";
+          serviceConfig.ExecStart = "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";
         };
 
         listssrht-process = {
@@ -102,8 +102,8 @@ in
             Type = "simple";
             User = user;
             Restart = "always";
+            ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.process worker --loglevel=info";
           };
-          script = "${cfg.python}/bin/celery -A ${drv.pname}.process worker --loglevel=info";
         };
 
         listssrht-lmtp = {
@@ -116,8 +116,8 @@ in
             Type = "simple";
             User = user;
             Restart = "always";
+            ExecStart = "${cfg.python}/bin/listssrht-lmtp";
           };
-          script = "${cfg.python}/bin/listssrht-lmtp";
         };
 
 
@@ -131,9 +131,8 @@ in
             Type = "simple";
             User = user;
             Restart = "always";
+            ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
           };
-
-          script = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
         };
       };
     };
diff --git a/nixos/modules/services/misc/sourcehut/meta.nix b/nixos/modules/services/misc/sourcehut/meta.nix
index 3fdf3240614e..56127a824eb4 100644
--- a/nixos/modules/services/misc/sourcehut/meta.nix
+++ b/nixos/modules/services/misc/sourcehut/meta.nix
@@ -152,9 +152,9 @@ in
             Type = "simple";
             User = user;
             Restart = "always";
+            ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
           };
 
-          serviceConfig.ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
         };
       };
     };
diff --git a/nixos/modules/services/misc/sourcehut/paste.nix b/nixos/modules/services/misc/sourcehut/paste.nix
index 3a9a5304e43c..b2d5151969ea 100644
--- a/nixos/modules/services/misc/sourcehut/paste.nix
+++ b/nixos/modules/services/misc/sourcehut/paste.nix
@@ -99,9 +99,9 @@ in
             Type = "simple";
             User = user;
             Restart = "always";
+            ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
           };
 
-          serviceConfig.ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
         };
       };
     };
diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
index c6c337233728..aec773b06692 100644
--- a/nixos/modules/services/misc/sourcehut/todo.nix
+++ b/nixos/modules/services/misc/sourcehut/todo.nix
@@ -86,7 +86,7 @@ in
 
           description = "todo.sr.ht website service";
 
-          script = "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";
+          serviceConfig.ExecStart = "${cfg.python}/bin/gunicorn ${drv.pname}.app:app -b ${cfg.address}:${toString port}";
         };
 
        todosrht-lmtp = {
@@ -99,9 +99,8 @@ in
            Type = "simple";
            User = user;
            Restart = "always";
+           ExecStart = "${cfg.python}/bin/todosrht-lmtp";
          };
-
-         script = "${cfg.python}/bin/todosrht-lmtp";
        };
 
         todosrht-webhooks = {
@@ -114,9 +113,9 @@ in
             Type = "simple";
             User = user;
             Restart = "always";
+            ExecStart = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
           };
 
-          script = "${cfg.python}/bin/celery -A ${drv.pname}.webhooks worker --loglevel=info";
         };
       };
     };
