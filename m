From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/35] minimal-bootstrap.writeTextFile: remove extra derivations
Date: Mon, 24 Apr 2023 05:08:09 +0000
Message-ID: <227914.patch.8ef86405b6b2@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/8ef86405b6b213fdf2ddcc3afe4fff1128eebd7c
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/stage0-posix/utils.nix       | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
index 13ff75d99a61..89b99977e42c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
@@ -45,9 +45,9 @@ rec {
         "--strict"
         "--file"
         (builtins.toFile "write-text-file.kaem" ''
-          target=''${out}${destination}
-          if match x${if builtins.dirOf destination == "" then "0" else "1"} x1; then
-            mkdir -p ''${out}${builtins.dirOf destination}
+          target=''${out}''${destination}
+          if match x''${mkdirDestination} x1; then
+            mkdir -p ''${out}''${destinationDir}
           fi
           cp ''${textPath} ''${target}
           if match x''${executable} x1; then
@@ -57,6 +57,9 @@ rec {
       ];
 
       PATH = lib.makeBinPath [ mescc-tools-extra ];
+      mkdirDestination = if builtins.dirOf destination == "." then "0" else "1";
+      destinationDir = builtins.dirOf destination;
+      inherit destination;
     };
 
   writeText = name: text: writeTextFile {inherit name text;};
