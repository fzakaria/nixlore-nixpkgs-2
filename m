From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs.fish: use buildPackages for building completions/translations
Date: Wed, 22 Dec 2021 07:11:51 +0000
Message-ID: <151697.patch.93ce871a2b5f@nixpkgs.nixlore.dev>
In-Reply-To: <151697@nixpkgs.nixlore.dev>
References: <151697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151697/commits/93ce871a2b5f7cab9beec542e07413a154c581e4
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 8dd7101947fa..d46a492f6769 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -36,8 +36,8 @@ let
 
   babelfishTranslate = path: name:
     pkgs.runCommand "${name}.fish" {
-      nativeBuildInputs = [ pkgs.babelfish ];
-    } "${pkgs.babelfish}/bin/babelfish < ${path} > $out;";
+      nativeBuildInputs = [ pkgs.buildPackages.babelfish ];
+    } "${pkgs.buildPackages.babelfish}/bin/babelfish < ${path} > $out;";
 
 in
 
@@ -271,7 +271,7 @@ in
             ''
               mkdir -p $out
               if [ -d $package/share/man ]; then
-                find $package/share/man -type f | xargs ${pkgs.python3.interpreter} ${patchedGenerator}/create_manpage_completions.py --directory $out >/dev/null
+                find $package/share/man -type f | xargs ${pkgs.buildPackages.python3.interpreter} ${patchedGenerator}/create_manpage_completions.py --directory $out >/dev/null
               fi
             '';
         in
