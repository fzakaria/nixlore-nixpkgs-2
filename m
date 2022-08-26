From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/tests: add tests for findSuffix and find
Date: Fri, 26 Aug 2022 05:22:23 +0000
Message-ID: <188354.patch.905c19b10598@nixpkgs.nixlore.dev>
In-Reply-To: <188354@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354/commits/905c19b105981be0b0ae4facb0786758decbda03
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix                            | 20 +++++++++++++++++++
 lib/tests/testData/files/itchy.foo            |  0
 .../testData/files/subfolder/scratchy.foo     |  0
 3 files changed, 20 insertions(+)
 create mode 100644 lib/tests/testData/files/itchy.foo
 create mode 100644 lib/tests/testData/files/subfolder/scratchy.foo

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 31c938a8ffda..547db54ed3fa 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1398,4 +1398,24 @@ runTests {
     expr = (with types; either int (listOf (either bool str))).description;
     expected = "signed integer or list of (boolean or string)";
   };
+
+  testFind = {
+    expr = filesystem.find ".+\\.foo" ./testData/files;
+    expected = [ ./testData/files/itchy.foo ./testData/files/subfolder/scratchy.foo ];
+  };
+
+  testFindSuffix = {
+    expr = filesystem.findSuffix ".foo" ./testData/files;
+    expected = [ ./testData/files/itchy.foo ./testData/files/subfolder/scratchy.foo ];
+  };
+
+  testFindEmpty = {
+    expr = filesystem.find "A1xfAhg" ./testData/files;
+    expected = [];
+  };
+
+  testFindSuffixEmpty = {
+    expr = filesystem.findSuffix "A1xfAhg" ./testData/files;
+    expected = [];
+  };
 }
diff --git a/lib/tests/testData/files/itchy.foo b/lib/tests/testData/files/itchy.foo
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/lib/tests/testData/files/subfolder/scratchy.foo b/lib/tests/testData/files/subfolder/scratchy.foo
new file mode 100644
index 000000000000..e69de29bb2d1
