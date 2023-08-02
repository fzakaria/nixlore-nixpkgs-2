From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] nimPackages.db_connector: package broken out of standard library
Date: Wed, 02 Aug 2023 14:42:01 +0000
Message-ID: <246800.patch.13df68506e63@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/13df68506e632a15e95d57252cec4d9f0ea20701
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/db_connector/default.nix     | 19 +++++++++++++++++++
 pkgs/top-level/nim-packages.nix               |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/nim-packages/db_connector/default.nix

diff --git a/pkgs/development/nim-packages/db_connector/default.nix b/pkgs/development/nim-packages/db_connector/default.nix
new file mode 100644
index 000000000000..287d6fd0552c
--- /dev/null
+++ b/pkgs/development/nim-packages/db_connector/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildNimPackage, fetchFromGitHub }:
+
+buildNimPackage (final: prev: {
+  pname = "db_connector";
+  version = "unstable-2023-02-23";
+  src = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "db_connector";
+    rev = "e65693709dd042bc723c8f1d46cc528701f1c479";
+    hash = "sha256-g5X51VbES8OxR5m9WexK70Yo6S2PnroKLabj1cUu1P0=";
+  };
+  doCheck = false; # tests only worked in the Nim sources
+  meta = final.src.meta // {
+    description = "Unified db connector in Nim";
+    homepage = "https://github.com/nim-lang/db_connector";
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [ ehmry ];
+  };
+})
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index 1cae7145347a..5527b9a75e58 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -31,6 +31,8 @@ lib.makeScope newScope (self:
 
     coap = callPackage  ../development/nim-packages/coap { };
 
+    db_connector = callPackage ../development/nim-packages/db_connector { };
+
     docopt = callPackage ../development/nim-packages/docopt { };
 
     eris = callPackage ../development/nim-packages/eris { };
