From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanopb: add tests for running nanopb_generator.py directly
Date: Sat, 12 Dec 2026 22:06:46 +0000
Message-ID: <601547.patch.ab64e6e547a2@nixpkgs.nixlore.dev>
In-Reply-To: <601547@nixpkgs.nixlore.dev>
References: <601547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601547/commits/ab64e6e547a29eba1f8f816efed0977584f1665f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing tests only exercise protoc-gen-nanopb. Add two tests that run
the nanopb_generator.py entry point:

- generator-py-without-protoc: the generator shells out to protoc, so it
  must work when the caller does not have protoc on PATH.
- generator-py-ignores-user-site: a protobuf in the user site-packages
  must not shadow the one nanopb was built against.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
(cherry picked from commit 96168d8fe73da80642a9303b1370d8bc333fdbe0)
---
 pkgs/by-name/na/nanopb/package.nix            |  2 +
 .../default.nix                               | 43 +++++++++++++++++++
 .../simple.proto                              |  5 +++
 .../default.nix                               | 34 +++++++++++++++
 .../simple.proto                              |  5 +++
 5 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/na/nanopb/test-generator-py-ignores-user-site/default.nix
 create mode 100644 pkgs/by-name/na/nanopb/test-generator-py-ignores-user-site/simple.proto
 create mode 100644 pkgs/by-name/na/nanopb/test-generator-py-without-protoc/default.nix
 create mode 100644 pkgs/by-name/na/nanopb/test-generator-py-without-protoc/simple.proto

diff --git a/pkgs/by-name/na/nanopb/package.nix b/pkgs/by-name/na/nanopb/package.nix
index 3aa117b922c8..e5608fcf5db9 100644
--- a/pkgs/by-name/na/nanopb/package.nix
+++ b/pkgs/by-name/na/nanopb/package.nix
@@ -98,6 +98,8 @@ stdenvNoCC.mkDerivation (
         simple-proto3 = callPackage ./test-simple-proto3 { };
         message-with-annotations = callPackage ./test-message-with-annotations { };
         message-with-options = callPackage ./test-message-with-options { };
+        generator-py-without-protoc = callPackage ./test-generator-py-without-protoc { };
+        generator-py-ignores-user-site = callPackage ./test-generator-py-ignores-user-site { };
       };
     };
 
diff --git a/pkgs/by-name/na/nanopb/test-generator-py-ignores-user-site/default.nix b/pkgs/by-name/na/nanopb/test-generator-py-ignores-user-site/default.nix
new file mode 100644
index 000000000000..af21c2fd5456
--- /dev/null
+++ b/pkgs/by-name/na/nanopb/test-generator-py-ignores-user-site/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenvNoCC,
+  python3,
+  nanopb,
+}:
+
+# nanopb_generator.py must use the protobuf it was built against, not one from
+# the user's site-packages (~/.local). Plant a broken protobuf there and make
+# sure the generator still works.
+stdenvNoCC.mkDerivation {
+  name = "nanopb-test-generator-py-ignores-user-site";
+  meta.timeout = 60;
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.unions [ ./simple.proto ];
+  };
+
+  buildInputs = [ nanopb ];
+
+  dontInstall = true;
+  buildPhase = ''
+    # Python's setup hook (propagated through nanopb) disables the user site
+    # for the whole build; undo that to model a user's interactive shell.
+    unset PYTHONNOUSERSITE
+
+    export PYTHONUSERBASE=$TMPDIR/userbase
+    usersite=$PYTHONUSERBASE/${python3.sitePackages}
+    mkdir -p $usersite/google/protobuf
+    touch $usersite/google/__init__.py
+    echo 'raise ImportError("shadowed protobuf from the user site was imported")' \
+      > $usersite/google/protobuf/__init__.py
+
+    mkdir $out
+    ${nanopb}/bin/nanopb_generator.py --output-dir=$out simple.proto
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    grep -q SimpleMessage $out/simple.pb.c || (echo "ERROR: SimpleMessage not found in $out/simple.pb.c"; exit 1)
+    grep -q SimpleMessage $out/simple.pb.h || (echo "ERROR: SimpleMessage not found in $out/simple.pb.h"; exit 1)
+  '';
+}
diff --git a/pkgs/by-name/na/nanopb/test-generator-py-ignores-user-site/simple.proto b/pkgs/by-name/na/nanopb/test-generator-py-ignores-user-site/simple.proto
new file mode 100644
index 000000000000..b02936b1ae26
--- /dev/null
+++ b/pkgs/by-name/na/nanopb/test-generator-py-ignores-user-site/simple.proto
@@ -0,0 +1,5 @@
+syntax = "proto2";
+
+message SimpleMessage {
+  required int32 lucky_number = 1;
+}
diff --git a/pkgs/by-name/na/nanopb/test-generator-py-without-protoc/default.nix b/pkgs/by-name/na/nanopb/test-generator-py-without-protoc/default.nix
new file mode 100644
index 000000000000..326706e0f9ae
--- /dev/null
+++ b/pkgs/by-name/na/nanopb/test-generator-py-without-protoc/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenvNoCC,
+  nanopb,
+}:
+
+# nanopb_generator.py must work standalone: it shells out to protoc, so it has
+# to bring protoc along instead of relying on the caller's PATH. Nothing here
+# puts nanopb (and its propagated protobuf) on PATH on purpose.
+stdenvNoCC.mkDerivation {
+  name = "nanopb-test-generator-py-without-protoc";
+  meta.timeout = 60;
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.unions [ ./simple.proto ];
+  };
+
+  dontInstall = true;
+  buildPhase = ''
+    if command -v protoc >/dev/null; then
+      echo "ERROR: protoc is on PATH, this test would not prove anything"
+      exit 1
+    fi
+
+    mkdir $out
+    ${nanopb}/bin/nanopb_generator.py --output-dir=$out simple.proto
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    grep -q SimpleMessage $out/simple.pb.c || (echo "ERROR: SimpleMessage not found in $out/simple.pb.c"; exit 1)
+    grep -q SimpleMessage $out/simple.pb.h || (echo "ERROR: SimpleMessage not found in $out/simple.pb.h"; exit 1)
+  '';
+}
diff --git a/pkgs/by-name/na/nanopb/test-generator-py-without-protoc/simple.proto b/pkgs/by-name/na/nanopb/test-generator-py-without-protoc/simple.proto
new file mode 100644
index 000000000000..b02936b1ae26
--- /dev/null
+++ b/pkgs/by-name/na/nanopb/test-generator-py-without-protoc/simple.proto
@@ -0,0 +1,5 @@
+syntax = "proto2";
+
+message SimpleMessage {
+  required int32 lucky_number = 1;
+}
