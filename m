From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] [WIP]
Date: Sun, 09 Jan 2022 17:35:41 +0000
Message-ID: <154168.patch.ac042d6ad5ef@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168/commits/ac042d6ad5efee1e2afb7066bf9727525c48d62e
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-test-driver/common.py    | 10 ----------
 nixos/tests/nixos-test-driver/files.py     |  2 +-
 nixos/tests/nixos-test-driver/low_level.py |  2 +-
 nixos/tests/nixos-test-driver/x11.py       |  2 +-
 4 files changed, 3 insertions(+), 13 deletions(-)

diff --git a/nixos/tests/nixos-test-driver/common.py b/nixos/tests/nixos-test-driver/common.py
index 39202586cbd3..4d4c651828f7 100644
--- a/nixos/tests/nixos-test-driver/common.py
+++ b/nixos/tests/nixos-test-driver/common.py
@@ -14,16 +14,6 @@ def host_files_same(path1, path2):
     return check_call(["diff", path1, path2])
 
 
-@contextmanager
-def must_raise(exception_text, exception_class=Exception):
-    try:
-        yield
-    except exception_class as e:
-        if exception_text in str(e):
-            return
-    raise Exception(f"Expected exception {repr(exception_text)}")
-
-
 @contextmanager
 def no_sleep():
     import time
diff --git a/nixos/tests/nixos-test-driver/files.py b/nixos/tests/nixos-test-driver/files.py
index ac18c16bea45..5ddb340f524d 100644
--- a/nixos/tests/nixos-test-driver/files.py
+++ b/nixos/tests/nixos-test-driver/files.py
@@ -1,6 +1,6 @@
 from tempfile import TemporaryDirectory
 
-out = Path(os.environ.get("out", "."))
+out = driver.out_dir
 
 with subtest("File copy methods"):
     for method in [machine.copy_from_host, machine.copy_from_host_via_shell]:
diff --git a/nixos/tests/nixos-test-driver/low_level.py b/nixos/tests/nixos-test-driver/low_level.py
index f885afef8f3b..f1727b4b9e69 100644
--- a/nixos/tests/nixos-test-driver/low_level.py
+++ b/nixos/tests/nixos-test-driver/low_level.py
@@ -1,6 +1,6 @@
 from test_driver.machine import retry
 
-with subtest("various")
+with subtest("various"):
     # Test that "machine" alias is properly exported:
     assert machine is basic
     assert isinstance(machine, Machine)
diff --git a/nixos/tests/nixos-test-driver/x11.py b/nixos/tests/nixos-test-driver/x11.py
index 4eb52b16576f..60ef991ab6ac 100644
--- a/nixos/tests/nixos-test-driver/x11.py
+++ b/nixos/tests/nixos-test-driver/x11.py
@@ -1,4 +1,4 @@
-out = Path(os.environ.get("out", "."))
+out = driver.out_dir
 
 with subtest("wait_for_x"):
     machine.wait_for_x()
