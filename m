From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/release: allow nodejs 16.20.1 to be cached on Hydra temporarily
Date: Fri, 23 Jun 2023 16:01:25 +0000
Message-ID: <239406.patch.4968ffb38a8b@nixpkgs.nixlore.dev>
In-Reply-To: <239406@nixpkgs.nixlore.dev>
References: <239406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239406/commits/4968ffb38a8b24db4891dc10b3defee1430afe25
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 6d1070dfa5ef..8f470925fac4 100644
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
