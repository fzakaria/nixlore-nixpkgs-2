From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] some fixups /cc @Synthetica9
Date: Wed, 02 Jun 2021 19:54:45 +0000
Message-ID: <125418.patch.e8dc1a984ccf@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418/commits/e8dc1a984ccfa3378cef657c113825c5fb52aa24
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/lib/driver.py | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
index d8159f0ca544..419c8eb84f21 100644
--- a/nixos/lib/test-driver/lib/driver.py
+++ b/nixos/lib/test-driver/lib/driver.py
@@ -112,11 +112,9 @@ class Driver():
             try:
                 yield
                 return True
-            except Exception as e:
-                self.log(f'Test "{name}" failed with error: "{e}"')
-                raise e
-
-        return False
+            except:
+                self.log(f'Test "{name}" failed with error:')
+                raise
 
     def export_symbols(self):
         global machines
@@ -141,7 +139,7 @@ class Driver():
             exec(os.environ["testScript"])
 
     def run_tests(self) -> None:
-        tests = os.environ.get("tests", None)
+        tests = os.environ.get("tests")
         if tests is not None:
             with self.log.nested("running the VM test script"):
                 try:
