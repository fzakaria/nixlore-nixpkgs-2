From: "Lev" <3114081+ldub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] PR feedback
Date: Sat, 25 Mar 2023 22:17:55 +0000
Message-ID: <223144.patch.cd27e57ad7a1@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144/commits/cd27e57ad7a155d8b3a6fff813ebc195f2646ca3
X-GitHub-Login: ldub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 318eb7e1271c..9958b425279f 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -404,18 +404,14 @@ rec {
           buildInputs = [ argbash ];
         } ''
         # Run argbash on the input
-        argbash -o "argbashed-script.sh" "${templateFile}"
-
-        # Copy the output script to the $out directory
-        mkdir -p $out
-        cp "argbashed-script.sh" "$out/argbashed-script.sh"
+        argbash -o "$out" "${templateFile}"
       '';
     in
     writeShellApplication {
       inherit name;
       inherit runtimeInputs;
       inherit checkPhase;
-      text = builtins.readFile "${argbashedText}/argbashed-script.sh";
+      text = builtins.readFile "${argbashedText}";
     };
 
   # Create a C binary
