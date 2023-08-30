From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivial-builders/writeTextFile: implement with C in a fixed output derivation
Date: Wed, 30 Aug 2023 21:43:38 +0000
Message-ID: <252444.patch.8261d8e6e007@nixpkgs.nixlore.dev>
In-Reply-To: <252444@nixpkgs.nixlore.dev>
References: <252444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252444/commits/8261d8e6e0074959e49d5a669e0fa496e7aebfc7
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../trivial-builders/default.nix              | 98 +++++++++++++++----
 1 file changed, 77 insertions(+), 21 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 3d2a5512c58e9..b86e651bc88e4 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -142,31 +142,87 @@ rec {
     , preferLocalBuild ? true
     }:
     let
+      builder = writeCBin "write-text" ''
+        #include<stdio.h>
+        #include<stdlib.h>
+        #include<string.h>
+        #include<sys/stat.h>
+        #include<errno.h>
+
+        const char* nix_fd_line = "@nix { \"action\": \"setPhase\", \"phase\": \"generateFile\" }\n";
+
+        int main() {
+          char* env_out = getenv("out");
+          char* env_text = getenv("text");
+          char* env_NIX_LOG_FD = getenv("NIX_LOG_FD");
+
+          int nix_fd = atoi(env_NIX_LOG_FD);
+          fprintf(stderr, "fd: %i\n", nix_fd);
+
+          FILE *f;
+          if ((f = fopen(env_out, "w")) == NULL) {
+            fprintf(stderr, "can't open output file: %s\n", strerror(errno));
+            exit(1);
+          }
+          fprintf(stderr, "writing...\n");
+          if (fprintf(f, "%s", env_text)) {
+            fprintf(stderr, "can't write to the output file: %s\n", strerror(errno));
+            exit(1);
+          }
+          fflush(f);
+          fclose(f);
+          chmod(env_out, 0444);
+          struct stat statbuf;
+          if (stat(env_out, &statbuf)) {
+            fprintf(stderr, "can't write out file: %s\n", strerror(errno));
+          }
+          fprintf(stderr, "finishing...\n");
+          fflush(stderr);
+          exit(0);
+        }
+      '';
+      file = builtins.derivation {
+        inherit name text allowSubstitutes preferLocalBuild;
+        inherit (stdenv) system;
+        builder = "${builder}/bin/${builder.name}";
+        args = [];
+
+        outputHashMode = "flat";
+        outputHashAlgo = "sha256";
+        outputHash = builtins.hashString "sha256" text;
+
+        # inherit meta;
+      };
+      needPostBuild = (destination != "") || (checkPhase != "") || executable;
+
       matches = builtins.match "/bin/([^/]+)" destination;
-    in
-    runCommand name
-      { inherit text executable checkPhase allowSubstitutes preferLocalBuild;
-        passAsFile = [ "text" ];
-        meta = lib.optionalAttrs (executable && matches != null) {
-          mainProgram = lib.head matches;
-        } // meta;
-      }
-      ''
-        target=$out${lib.escapeShellArg destination}
-        mkdir -p "$(dirname "$target")"
+      postBuild = runCommand name
+        { inherit executable checkPhase allowSubstitutes preferLocalBuild;
 
-        if [ -e "$textPath" ]; then
-          mv "$textPath" "$target"
-        else
-          echo -n "$text" > "$target"
-        fi
+          inherit file;
 
-        if [ -n "$executable" ]; then
-          chmod +x "$target"
-        fi
+          meta = lib.optionalAttrs (executable && matches != null) {
+            mainProgram = lib.head matches;
+          } // meta;
+        }
+        ''
+          destination="${lib.escapeShellArg destination}"
+          target="$out$destination"
+
+          if [ ! -z "$destination" ]; then
+            mkdir -p "$(dirname "$target")"
+          fi
+
+          cp "$file" "$target"
+
+          if [ -n "$executable" ]; then
+            chmod +x "$target"
+          fi
+
+          eval "$checkPhase"
+        '';
+    in if needPostBuild then postBuild else file;
 
-        eval "$checkPhase"
-      '';
 
   /*
    Writes a text file to nix store with no optional parameters available.
