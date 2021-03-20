From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] !fixup get rid of trailing comment hack
Date: Sat, 20 Mar 2021 23:01:10 +0000
Message-ID: <117073.patch.66454f0e5a17@nixpkgs.nixlore.dev>
In-Reply-To: <117073@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073/commits/66454f0e5a1720b8ac9886ef79ce863b8f6ee0a0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/inspircd.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/inspircd.nix b/nixos/tests/inspircd.nix
index b2975091d365..ceeca970f5fe 100644
--- a/nixos/tests/inspircd.nix
+++ b/nixos/tests/inspircd.nix
@@ -74,9 +74,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         ${client}.succeed(
             "grep '${msg other}$' ${iiDir}/${server}/#${channel}/out"
         )
-      '') clients ++ [
-        "# trailing comment to please reformatter :)"
-      ];
+      '') clients;
 
       # foldl', but requires a non-empty list instead of a start value
       reduce = f: list:
@@ -88,9 +86,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       # run clientScript for all clients so that every list
       # entry is executed by every client before advancing
       # to the next one.
-      ${lib.concatStringsSep "\n"
-        (reduce
-          (a: b: lib.zipListsWith (cs: c: cs + "\n" + c) a b)
-          (builtins.map clientScript clients))}
-    '';
+    '' + lib.concatStrings
+      (reduce
+        (a: b: lib.zipListsWith (cs: c: cs + "\n" + c) a b)
+        (builtins.map clientScript clients));
 })
