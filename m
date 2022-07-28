From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/stage.nix: rename mkMuslParsedPlatform, improve comment
Date: Thu, 28 Jul 2022 19:31:27 +0000
Message-ID: <183459.patch.2f4be6d6fdc9@nixpkgs.nixlore.dev>
In-Reply-To: <183459@nixpkgs.nixlore.dev>
References: <183459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183459/commits/2f4be6d6fdc9d27fae8a140d30c7d0c533cc61b4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing name and descriptive comment for mkMuslParsedPlatform are
not so great, and has led to people misunderstanding what it does:

  https://github.com/NixOS/nixpkgs/pull/182807#discussion_r931700293

Let's help ensure that additional case-branches are added correctly in
the future by explaining what this function is supposed to do.
---
 pkgs/top-level/stage.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index e78197bd0363..4b52d4cd47ca 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -65,8 +65,11 @@
 
 let
   # This is a function from parsed platforms (like
-  # stdenv.hostPlatform.parsed) to parsed platforms.
-  makeMuslParsedPlatform = parsed:
+  # stdenv.hostPlatform.parsed) to parsed platforms.  The platform it
+  # returns should use musl libc, but otherwise be as similar to the
+  # argument as possible.  This is used to synthesize a hostPlatform
+  # for pkgsMusl and pkgsCross.
+  platformWithMuslLibc = parsed:
     # The following line guarantees that the output of this function
     # is a well-formed platform with no missing fields.  It will be
     # uncommented in a separate PR, in case it breaks the build.
@@ -214,7 +217,7 @@ let
       })] ++ overlays;
       ${if stdenv.hostPlatform == stdenv.buildPlatform
         then "localSystem" else "crossSystem"} = {
-        parsed = makeMuslParsedPlatform stdenv.hostPlatform.parsed;
+        parsed = platformWithMuslLibc stdenv.hostPlatform.parsed;
       };
     } else throw "Musl libc only supports Linux systems.";
 
@@ -258,7 +261,7 @@ let
     } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
       crossSystem = {
         isStatic = true;
-        parsed = makeMuslParsedPlatform stdenv.hostPlatform.parsed;
+        parsed = platformWithMuslLibc stdenv.hostPlatform.parsed;
       } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
         gcc.abi = "elfv2";
       };
