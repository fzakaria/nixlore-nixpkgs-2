From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] propagate exception to the top level script /cc @Syncthetica9
Date: Wed, 02 Jun 2021 19:54:46 +0000
Message-ID: <125418.patch.afcef9ac01f9@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/afcef9ac01f9d9b593c466ea5e6c130214f41bb5
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index 419c8eb84f21..f096128d417f 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -142,12 +142,7 @@ class Driver():
         tests = os.environ.get("tests")
         if tests is not None:
             with self.log.nested("running the VM test script"):
-                try:
-                    exec(tests, globals())
-                except Exception:
-                    common.eprint("error: ")
-                    traceback.print_exc()
-                    sys.exit(1)
+                exec(tests, globals())
         else:
             ptpython.repl.embed(
                 locals(), globals(),
