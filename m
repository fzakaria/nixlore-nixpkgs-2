From: "Amanda Cameron" <amanda@darkdna.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/greetd: Fix for nogroup removal.
Date: Sun, 19 Sep 2021 21:45:21 +0000
Message-ID: <138582.patch.bd28ff08d30e@nixpkgs.nixlore.dev>
In-Reply-To: <138582@nixpkgs.nixlore.dev>
References: <138582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138582/commits/bd28ff08d30e30b2753acb6c7fe3e7b8c4c43b7d
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/greetd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index c3072bf09964..d4f5dc267d09 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -99,7 +99,12 @@ in
 
     systemd.defaultUnit = "graphical.target";
 
-    users.users.greeter.isSystemUser = true;
+    users.users.greeter = {
+      isSystemUser = true;
+      group = "greeter";
+    };
+
+    users.groups.greeter = {};
   };
 
   meta.maintainers = with maintainers; [ queezle ];
