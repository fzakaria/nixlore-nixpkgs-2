From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] include latest ASDF from source
Date: Sun, 06 Nov 2022 13:11:43 +0000
Message-ID: <199851.patch.043dc81b658a@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851/commits/043dc81b658ad3118d9d1d7474b0612077b1b116
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-lite/README.md   | 4 ++++
 pkgs/development/lisp-modules-lite/default.nix | 9 +++++++++
 2 files changed, 13 insertions(+)

diff --git a/pkgs/development/lisp-modules-lite/README.md b/pkgs/development/lisp-modules-lite/README.md
index ad74d86b5aa0..3b86e95918f8 100644
--- a/pkgs/development/lisp-modules-lite/README.md
+++ b/pkgs/development/lisp-modules-lite/README.md
@@ -384,6 +384,10 @@ with rec {
 ...
 ```
 
+### Modern ASDF
+
+Are you unhappy with your bundled ASDF? Just include `asdf` as any other lisp dependency to get the latest one. It will automatically be picked up.
+
 ## Output: binary vs .fasl files
 
 Is your program itself intended to be used as a dependency? Then you don’t need to do anything special: pre-compiled .fasls will be left next to each .lisp file, and you can include your derivation itself as a `lispDependencies` entry for another lisp derivation.
diff --git a/pkgs/development/lisp-modules-lite/default.nix b/pkgs/development/lisp-modules-lite/default.nix
index e5b416966988..e92df9780f86 100644
--- a/pkgs/development/lisp-modules-lite/default.nix
+++ b/pkgs/development/lisp-modules-lite/default.nix
@@ -377,6 +377,15 @@ with callPackage ./utils.nix {};
     lispCheckDependencies = [ fiveam ];
   }) {};
 
+  asdf = callPackage (self: with self; lispify [ ] (pkgs.fetchFromGitLab {
+    name = "asdf-src";
+    domain = "gitlab.common-lisp.net";
+    owner = "asdf";
+    repo = "asdf";
+    rev = "3.3.6";
+    sha256 = "sha256-GCmGUMLniPakjyL/D/aEI93Y6bBxjdR+zxXdSgc9NWo=";
+  })) {};
+
   asdf-flv = callPackage (self: with self; lispify [ ] (pkgs.fetchFromGitHub {
     name = "net.didierverna.asdf-flv-src";
     owner = "didierverna";
