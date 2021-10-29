From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] {timedoctor,hyperspace-cli}: mark as broken
Date: Fri, 29 Oct 2021 15:32:06 +0000
Message-ID: <143683.patch.55226a0d9e1c@nixpkgs.nixlore.dev>
In-Reply-To: <143683@nixpkgs.nixlore.dev>
References: <143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143683/commits/55226a0d9e1c9ddb30114cbccb4ce96c045e2ff8
X-GitHub-Login: osintowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/timedoctor/default.nix | 2 ++
 pkgs/development/node-packages/default.nix      | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/pkgs/applications/office/timedoctor/default.nix b/pkgs/applications/office/timedoctor/default.nix
index 4b97f7b3dcd9..41273b7780e3 100644
--- a/pkgs/applications/office/timedoctor/default.nix
+++ b/pkgs/applications/office/timedoctor/default.nix
@@ -119,5 +119,7 @@ appimageTools.wrapType2 {
     license = licenses.unfree;
     maintainers = with maintainers; [ kamadorueda ];
     platforms = [ "x86_64-linux" ];
+    # gpgme for i686-linux failed to build.
+    broken = true;
   };
 }
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 63f909b5d646..5a4107f3c27f 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -89,6 +89,9 @@ let
           pkgs.lib.makeBinPath [ pkgs.nodejs ]
         }
       '';
+      # See: https://github.com/NixOS/nixpkgs/issues/142196
+      # [...]/@hyperspace/cli/node_modules/.bin/node-gyp-build: /usr/bin/env: bad interpreter: No such file or directory
+      meta.broken = true;
     };
 
     mdctl-cli = super."@medable/mdctl-cli".override {
