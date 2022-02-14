From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] doc/using/configuration: Move allowUnfree examples into own section
Date: Mon, 14 Feb 2022 22:27:17 +0000
Message-ID: <160061.patch.174f3046351a@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061/commits/174f3046351aa34047aa421b366b92b0412dffc1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way the disclaimer is more effective and the preceding docs
are more focused.
---
 doc/using/configuration.chapter.md | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index 932b24237c02..c57fe5c64388 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -19,7 +19,7 @@ The nixpkgs configuration for a NixOS system is set in the `configuration.nix`,
 ```nix
 {
   nixpkgs.config = {
-    allowUnfree = true;
+    allowBroken = true;
   };
 }
 ```
@@ -30,12 +30,10 @@ A user's nixpkgs configuration is stored in a user-specific configuration file l
 
 ```nix
 {
-  allowUnfree = true;
+  allowBroken = true;
 }
 ```
 
-Note that we are not able to test or build unfree software on Hydra due to policy. Most unfree licenses prohibit us from either executing or distributing the software.
-
 ## Installing broken packages {#sec-allow-broken}
 
 There are two ways to try compiling a package which has been marked as broken.
@@ -77,6 +75,8 @@ The difference between a package being unsupported on some system and being brok
 
 ## Installing unfree packages {#sec-allow-unfree}
 
+Note that we are not able to test or build unfree software on Hydra due to policy. Most unfree licenses prohibit us from either executing or distributing the software.
+
 There are several ways to tweak how Nix handles a package which has been marked as unfree.
 
 -   To temporarily allow all unfree packages, you can use an environment variable for a single invocation of the nix tools:
@@ -85,6 +85,14 @@ There are several ways to tweak how Nix handles a package which has been marked
     $ export NIXPKGS_ALLOW_UNFREE=1
     ```
 
+-   To allow all unfree software to be used, add to the Nixpkgs configuration:
+
+     ```nix
+    {
+      allowUnfree = true;
+    }
+    ```
+
 -   It is possible to permanently allow individual unfree packages, while still blocking unfree packages by default using the `allowUnfreePredicate` configuration option in the user configuration file.
 
     This option is a function which accepts a package as a parameter, and returns a boolean. The following example configuration accepts a package and always returns false:
