From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/release: allow nodejs 16.20.1 to be cached on Hydra temporarily
Date: Fri, 23 Jun 2023 19:11:11 +0000
Message-ID: <239438.patch.52288cfe0040@nixpkgs.nixlore.dev>
In-Reply-To: <239438@nixpkgs.nixlore.dev>
References: <239438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239438/commits/52288cfe00404952ab0d70d7efb2739ade8dddb0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4968ffb38a8b24db4891dc10b3defee1430afe25)
---
 pkgs/development/web/nodejs/v16.nix | 3 +++
 pkgs/top-level/release.nix          | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
index 71e853cfb05d..8b480d4440e8 100644
--- a/pkgs/development/web/nodejs/v16.nix
+++ b/pkgs/development/web/nodejs/v16.nix
@@ -10,6 +10,9 @@ let
 in
   buildNodejs {
     inherit enableNpm;
+    # If you do upgrade here, please update in pkgs/top-level/release.nix
+    # the permitted insecure version to ensure it gets cached for our users
+    # and backport this to stable release (23.05).
     version = "16.20.1";
     sha256 = "sha256-g+AzgeJx8aVhkYjnrqnYXZt+EvW+KijOt41ySe0it/E=";
     patches = [
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 6df315817048..99dc1f048ea6 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -25,7 +25,7 @@
       # and it will be too much painful for our users to recompile them
       # for no real reason.
       # Remove them for 23.11.
-      "nodejs-16.20.0"
+      "nodejs-16.20.1"
       "openssl-1.1.1u"
     ];
   }; }
