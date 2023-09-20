From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] goss,dgoss: add meta.mainProgram
Date: Wed, 20 Sep 2023 10:12:55 +0000
Message-ID: <256287.patch.add29dd22b9a@nixpkgs.nixlore.dev>
In-Reply-To: <256287@nixpkgs.nixlore.dev>
References: <256287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256287/commits/add29dd22b9a4e2193c3cb0e2f2a588a965e0253
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To run goss with `nix run .#goss` through the CLI
---
 pkgs/tools/misc/dgoss/default.nix | 3 ++-
 pkgs/tools/misc/goss/default.nix  | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/dgoss/default.nix b/pkgs/tools/misc/dgoss/default.nix
index 0ca97c9f63f1..a3651c3ef751 100644
--- a/pkgs/tools/misc/dgoss/default.nix
+++ b/pkgs/tools/misc/dgoss/default.nix
@@ -42,7 +42,8 @@ resholve.mkDerivation rec {
     changelog = "https://github.com/goss-org/goss/releases/tag/v${version}";
     description = "Convenience wrapper around goss that aims to bring the simplicity of goss to docker containers";
     license = licenses.asl20;
-    platforms = platforms.linux;
+    mainProgram = "dgoss";
     maintainers = with maintainers; [ hyzual anthonyroussel ];
+    platforms = platforms.linux;
   };
 }
diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
index 55fafb1059be..1cde0f54841b 100644
--- a/pkgs/tools/misc/goss/default.nix
+++ b/pkgs/tools/misc/goss/default.nix
@@ -51,7 +51,8 @@ buildGoModule rec {
       Once the test suite is written they can be executed, waited-on, or served as a health endpoint.
     '';
     license = licenses.asl20;
-    platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "goss";
     maintainers = with maintainers; [ hyzual jk anthonyroussel ];
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
