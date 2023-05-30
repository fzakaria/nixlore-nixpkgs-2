From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeTextFile: only accept boolean `executable` overrides
Date: Tue, 30 May 2023 13:17:37 +0000
Message-ID: <235001.patch.0ea25b090644@nixpkgs.nixlore.dev>
In-Reply-To: <235001@nixpkgs.nixlore.dev>
References: <235001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235001/commits/0ea25b0906444a934b0ea953fa319aa81dd2c246
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 7152f9a1be41..129324775425 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -141,11 +141,11 @@ rec {
     runCommand name
       { inherit text executable checkPhase allowSubstitutes preferLocalBuild;
         passAsFile = [ "text" ];
-        meta = lib.optionalAttrs (toString executable != "" && matches != null) {
+        meta = lib.optionalAttrs (executable && matches != null) {
           mainProgram = lib.head matches;
         } // meta;
       }
-      ''
+      (''
         target=$out${lib.escapeShellArg destination}
         mkdir -p "$(dirname "$target")"
 
@@ -154,13 +154,11 @@ rec {
         else
           echo -n "$text" > "$target"
         fi
-
-        if [ -n "$executable" ]; then
-          chmod +x "$target"
-        fi
-
+      '' + lib.optionalString executable ''
+        chmod +x "$target"
+      '' + ''
         eval "$checkPhase"
-      '';
+      '');
 
   /*
    Writes a text file to nix store with no optional parameters available.
