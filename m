From: "olaf" <olaf@klingt.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] or consistency use bob in tests instead of john
Date: Thu, 28 Jul 2022 15:02:11 +0000
Message-ID: <183361.patch.f5e7b38c82bf@nixpkgs.nixlore.dev>
In-Reply-To: <183361@nixpkgs.nixlore.dev>
References: <183361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183361/commits/f5e7b38c82bfd2a45cfb4997557b9cbf39ebfb38
X-GitHub-Login: olafklingt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/documize.nix              | 6 +++---
 nixos/tests/xmpp/xmpp-sendmessage.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/documize.nix b/nixos/tests/documize.nix
index 528bf5338ce0..fda79b1a0931 100644
--- a/nixos/tests/documize.nix
+++ b/nixos/tests/documize.nix
@@ -47,9 +47,9 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
             " --data 'dbhash={}'"
             " --data 'title=NixOS'"
             " --data 'message=Docs'"
-            " --data 'firstname=John'"
-            " --data 'lastname=Doe'"
-            " --data 'email=john.doe@nixos.org'"
+            " --data 'firstname=Bob'"
+            " --data 'lastname=Foobar'"
+            " --data 'email=bob.foobar@nixos.org'"
             " --data 'password=verysafe'"
             " -f localhost:3000/api/setup"
         ).format(dbhash)
diff --git a/nixos/tests/xmpp/xmpp-sendmessage.nix b/nixos/tests/xmpp/xmpp-sendmessage.nix
index 80dfcff2d0eb..4c009464b704 100644
--- a/nixos/tests/xmpp/xmpp-sendmessage.nix
+++ b/nixos/tests/xmpp/xmpp-sendmessage.nix
@@ -6,7 +6,7 @@ let
     Please find this *really* important attachment.
 
     Yours truly,
-    John
+    Bob
   '';
 in writeScriptBin "send-message" ''
 #!${(python3.withPackages (ps: [ ps.slixmpp ])).interpreter}
