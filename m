From: "galagora" <lightningstrikeiv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add galagora
Date: Mon, 20 Jul 2020 21:16:10 +0000
Message-ID: <93558.patch.167d5d8c3bb1@nixpkgs.nixlore.dev>
In-Reply-To: <93558@nixpkgs.nixlore.dev>
References: <93558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93558/commits/167d5d8c3bb1ecd937d58dde5fa7fbe4dcb1c48f
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 6 ++++++
 pkgs/applications/editors/android-studio/common.nix | 8 ++++++--
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6e3cba91d33c..ebbb8a633e45 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2928,6 +2928,12 @@
     githubId = 7047019;
     name = "Florent Becker";
   };
+  galagora = {
+    email = "lightningstrikeiv@gmail.com";
+    github = "galagora";
+    githubId = 45048741;
+    name = "Alwanga Oyango";
+  };
   gamb = {
     email = "adam.gamble@pm.me";
     github = "gamb";
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 7e519af58e33..3c7de8aafbbf 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -198,8 +198,12 @@ in runCommand
       # binaries are also distributed as proprietary software (unlike the
       # source-code itself).
       platforms = [ "x86_64-linux" ];
-      maintainers = with maintainers; ([ ]
-       ++ optional (channel == "stable") primeos);
+      maintainers = with maintainers; rec {
+        stable = [ primeos ];
+        beta = [ galagora ];
+        canary = [ ];
+        dev = canary;
+      }."${channel}";
     };
   }
   ''
