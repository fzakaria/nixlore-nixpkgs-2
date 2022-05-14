From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add 'exec' function
Date: Sat, 14 May 2022 11:40:42 +0000
Message-ID: <173006.patch.4368191110e3@nixpkgs.nixlore.dev>
In-Reply-To: <173006@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006/commits/4368191110e3738afbef2bf3f338200aea147f97
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 18616a189c26..a344e58159e8 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -151,6 +151,23 @@ rec {
     # Argument to check for null before passing it to `f`
     a: if a == null then a else f a;
 
+
+  /*
+    Convert derivation to path of main executable
+
+    Type: exec :: Derivation -> Path
+
+    Example:
+      exec pkgs.bash
+      => /nix/store/...-bash-x-x-x/bin/bash
+      exec pkgs.libnotify
+      => /nix/store/...-libnotify-x-x-x/bin/notify-send
+      exec (pkgs.writeShellScriptBin "abc.sh" "")
+      => /nix/store/...-abc.sh/bin/abc.sh
+  */
+  exec = pkg: "${pkg}/bin/${pkg.meta.mainProgram or pkg.pname or pkg.name}";
+
+
   # Pull in some builtins not included elsewhere.
   inherit (builtins)
     pathExists readFile isBool
