From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nimPackages.cbor: init at 20221007
Date: Thu, 29 Dec 2022 21:29:16 +0000
Message-ID: <208283.patch.46dbd6e78199@nixpkgs.nixlore.dev>
In-Reply-To: <208283@nixpkgs.nixlore.dev>
References: <208283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208283/commits/46dbd6e78199757e6004e075fb29bff7b8c95303
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/nim-packages/cbor/default.nix | 21 +++++++++++++++++++
 pkgs/top-level/nim-packages.nix               |  6 ++++--
 2 files changed, 25 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/nim-packages/cbor/default.nix

diff --git a/pkgs/development/nim-packages/cbor/default.nix b/pkgs/development/nim-packages/cbor/default.nix
new file mode 100644
index 000000000000..9302ca7a97e2
--- /dev/null
+++ b/pkgs/development/nim-packages/cbor/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildNimPackage, fetchFromSourcehut }:
+
+buildNimPackage rec {
+  pname = "cbor";
+  version = "20221007";
+  src = fetchFromSourcehut {
+    owner = "~ehmry";
+    repo = "nim_${pname}";
+    rev = version;
+    hash = "sha256-zFkYsXFRAiBrfz3VNML3l+rYrdJmczl0bfZcJSbHHbM=";
+  };
+  doCheck = true;
+  meta = with lib;
+    src.meta // {
+      description =
+        "Concise Binary Object Representation decoder and encoder (RFC8949)";
+      license = licenses.unlicense;
+      maintainers = [ maintainers.ehmry ];
+      mainProgram = "cbordiag";
+    };
+}
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index 2277a1f1b7b4..8f7ca59ebf43 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -16,10 +16,12 @@ lib.makeScope newScope (self:
 
     bumpy = callPackage ../development/nim-packages/bumpy { };
 
-    chroma = callPackage ../development/nim-packages/chroma { };
-
     c2nim = callPackage ../development/nim-packages/c2nim { };
 
+    cbor = callPackage ../development/nim-packages/cbor { };
+
+    chroma = callPackage ../development/nim-packages/chroma { };
+
     docopt = callPackage ../development/nim-packages/docopt { };
 
     flatty = callPackage ../development/nim-packages/flatty { };
