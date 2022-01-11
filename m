From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gofumpt: add tests
Date: Tue, 11 Jan 2022 15:14:08 +0000
Message-ID: <154583.patch.c3a449f46e3e@nixpkgs.nixlore.dev>
In-Reply-To: <154583@nixpkgs.nixlore.dev>
References: <154583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154583/commits/c3a449f46e3e383429bfc69741a8573159ed79cb
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gofumpt/default.nix | 19 +++++++++++++++++--
 pkgs/development/tools/gofumpt/hello.go    |  7 +++++++
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/gofumpt/hello.go

diff --git a/pkgs/development/tools/gofumpt/default.nix b/pkgs/development/tools/gofumpt/default.nix
index b807006369e5..82778189355e 100644
--- a/pkgs/development/tools/gofumpt/default.nix
+++ b/pkgs/development/tools/gofumpt/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, runCommand, gofumpt }:
 
 buildGoModule rec {
   pname = "gofumpt";
@@ -13,7 +13,22 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-RZPfdj+rimKGvRZKaXOirkd7ietri55rBofwa/l2z8s=";
 
-  doCheck = false;
+  # editorconfig-checker-disable
+  passthru.tests = {
+    simple = runCommand "gofumpt-test" { } ''
+      ${gofumpt}/bin/gofumpt > $out <<EOF
+      package main
+      import  "fmt" 
+
+      func main (    ){
+      fmt.  Println("Hello World!") 
+      }
+      EOF
+
+      [ "$(cat $out)" = "$(cat ${./hello.go})" ]
+    '';
+  };
+  # editorconfig-checker-enable
 
   meta = with lib; {
     description = "A stricter gofmt";
diff --git a/pkgs/development/tools/gofumpt/hello.go b/pkgs/development/tools/gofumpt/hello.go
new file mode 100644
index 000000000000..b1b14d0c797c
--- /dev/null
+++ b/pkgs/development/tools/gofumpt/hello.go
@@ -0,0 +1,7 @@
+package main
+
+import "fmt"
+
+func main() {
+	fmt.Println("Hello World!")
+}
