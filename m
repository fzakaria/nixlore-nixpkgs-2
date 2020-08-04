From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add build action
Date: Tue, 04 Aug 2020 12:48:05 +0000
Message-ID: <94658.patch.b38cc83f8b9f@nixpkgs.nixlore.dev>
In-Reply-To: <94658@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658/commits/b38cc83f8b9f6082691ea123c553355d634ee1ed
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS          |  1 +
 .github/workflows/build.yml | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 .github/workflows/build.yml

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 4be9ae506ea1..52a4098a3717 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -12,6 +12,7 @@
 
 # GitHub actions
 /.github/workflows @Mic92 @zowoq
+/.github/workflows/build.yml @Mic92 @Kloenk
 
 # EditorConfig
 /.editorconfig @Mic92 @zowoq
diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
new file mode 100644
index 000000000000..2b6190bc7620
--- /dev/null
+++ b/.github/workflows/build.yml
@@ -0,0 +1,28 @@
+name: "Build Packages"
+
+on:
+  pull_request:
+    branches:
+      - master
+
+jobs:
+  macos:
+    runs-on: macos-latest
+    steps:
+    - uses: actions/checkout@v2
+      with:
+        fetch-depth: 0
+    - uses: cachix/install-nix-action@v10
+      with:
+        nix_path: nixpkgs=.
+    - uses: kloenk/ofbuild@0.0.2
+  ubuntu:
+    runs-on: ubuntu-latest
+    steps:
+    - uses: actions/checkout@v2
+      with:
+        fetch-depth: 0
+    - uses: cachix/install-nix-action@v10
+      with:
+        nix_path: nixpkgs=.
+    - uses: kloenk/ofbuild@0.0.2
