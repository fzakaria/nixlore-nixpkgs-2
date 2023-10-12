From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/paper-age: init
Date: Thu, 12 Oct 2023 18:24:58 +0000
Message-ID: <260740.patch.632286ea917b@nixpkgs.nixlore.dev>
In-Reply-To: <260740@nixpkgs.nixlore.dev>
References: <260740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260740/commits/632286ea917b1391bd6b2f404a8f2922ee680ef1
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/paper-age.nix | 59 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 nixos/tests/paper-age.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3f19ed548121..db435c464aab 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -607,6 +607,7 @@ in {
   pam-u2f = handleTest ./pam/pam-u2f.nix {};
   pam-ussh = handleTest ./pam/pam-ussh.nix {};
   pam-zfs-key = handleTest ./pam/zfs-key.nix {};
+  paper-age = handleTest ./paper-age.nix {};
   pass-secret-service = handleTest ./pass-secret-service.nix {};
   patroni = handleTestOn ["x86_64-linux"] ./patroni.nix {};
   pantalaimon = handleTest ./matrix/pantalaimon.nix {};
diff --git a/nixos/tests/paper-age.nix b/nixos/tests/paper-age.nix
new file mode 100644
index 000000000000..a8636d5d6293
--- /dev/null
+++ b/nixos/tests/paper-age.nix
@@ -0,0 +1,59 @@
+import ./make-test-python.nix ({ pkgs, ...} :
+  let
+    payload = "my-payload";
+    secret = "my-secret";
+    fake-pinentry = pkgs.writeScriptBin "fake-pinentry" ''
+#!/bin/sh
+# Author: Daniel Kahn Gillmor <dkg@fifthhorseman.net>
+#
+# License: Creative Commons Zero ("Public Domain Dedication") --
+# Anyone may reuse it, modify it, redistribute it for any purpose.
+# Copied from https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=blob;f=tests/fake-pinentries/fake-pinentry.sh;h=44aca215a5c14acd7df013cfa08a65827062a31d;hb=16b6b7753229a41fb3b4bf77d34873db8f3cb682
+
+echo "OK This is only for test suites, and should never be used in production"
+while read cmd rest; do
+    cmd=$(printf "%s" "$cmd" | tr 'A-Z' 'a-z')
+    if [ -z "$cmd" ]; then
+        continue;
+    fi
+    case "$cmd" in
+        \#*)
+        ;;
+        getpin)
+            echo "D ${secret}"
+            echo "OK"
+            ;;
+        bye)
+            echo "OK"
+            exit 0
+            ;;
+        *)
+            echo "OK"
+            ;;
+    esac
+done
+    '';
+  in  {
+    name = "paper-age";
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ tomfitzhenry ];
+    };
+
+    nodes.default = { ... }: {
+      environment.systemPackages = [
+        pkgs.paper-age
+        pkgs.rage
+        pkgs.zbar
+
+        fake-pinentry
+      ];
+    };
+
+    testScript = ''
+      start_all()
+      default.wait_for_unit("multi-user.target")
+      pw = default.succeed("printf ${payload} | PAPERAGE_PASSPHRASE=${secret} paper-age -o - | zbarimg --quiet --raw - | PINENTRY_PROGRAM=fake-pinentry rage -d")
+      print(pw)
+      assert pw == "${payload}"
+  '';
+  })
