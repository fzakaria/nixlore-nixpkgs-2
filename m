From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] test-driver: Run ptpython REPL at global scope
Date: Sun, 31 Jan 2021 18:23:21 +0000
Message-ID: <111486.patch.37ebe76eeca5@nixpkgs.nixlore.dev>
In-Reply-To: <111486@nixpkgs.nixlore.dev>
References: <111486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111486/commits/37ebe76eeca52e6bf1fe2291daa41be984734078
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround for
https://github.com/prompt-toolkit/ptpython/issues/279, which was making
it impossible to run the installer test interactively:

>>> start_all()
…
>>> test_script()
…
machine # [  382.137683] reboot: Power down
(7.06 seconds)
(8.23 seconds)
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/lbn2xnibdcvpgkpbrkdh2vlf1ap6930v-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 888, in test_script
    exec(os.environ["testScript"])
  File "<string>", line 69, in <module>
  File "<string>", line 18, in create_machine_named
NameError: name 'default_flags' is not defined

name 'default_flags' is not defined

There’s no reason to expose the local variables of the run_tests
function, anyway.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 nixos/lib/test-driver/test-driver.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 96b75a49928f..2b21944830e6 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -885,7 +885,7 @@ def join_all() -> None:
 
 
 def test_script() -> None:
-    exec(os.environ["testScript"])
+    exec(os.environ["testScript"], globals())
 
 
 def run_tests() -> None:
@@ -900,7 +900,7 @@ def run_tests() -> None:
                 traceback.print_exc()
                 sys.exit(1)
     else:
-        ptpython.repl.embed(locals(), globals())
+        ptpython.repl.embed(globals())
 
     # TODO: Collect coverage data
 
