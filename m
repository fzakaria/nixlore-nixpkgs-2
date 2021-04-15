From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.ds: init at 1.3.0
Date: Thu, 15 Apr 2021 00:12:05 +0000
Message-ID: <119489.patch.68d629d82922@nixpkgs.nixlore.dev>
In-Reply-To: <119489@nixpkgs.nixlore.dev>
References: <119489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119489/commits/68d629d82922bd93c90fed3db3abf324c7232c73
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/ds/default.nix | 28 ++++++++++++++++++++
 pkgs/top-level/php-packages.nix              |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/php-packages/ds/default.nix

diff --git a/pkgs/development/php-packages/ds/default.nix b/pkgs/development/php-packages/ds/default.nix
new file mode 100644
index 000000000000..06bee8c3332f
--- /dev/null
+++ b/pkgs/development/php-packages/ds/default.nix
@@ -0,0 +1,28 @@
+{ buildPecl, fetchFromGitHub, php, lib, pcre2 }:
+let
+  pname = "ds";
+  version = "1.3.0";
+in php.buildPecl rec {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "php-ds";
+    repo = "ext-ds";
+    rev = "v${version}";
+    sha256 = "08fqn5q0p0d6qny08xkr2nnlkgmrr2chvda21ch231xnwd12s52p";
+  };
+
+  buildInputs = [
+    pcre2
+  ];
+
+  internalDeps = with php.extensions; [
+    json
+  ];
+
+  meta = with lib; {
+    description = "An extension providing efficient data structures for PHP 7";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ ajs124 das_j ] ++ teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 3bbcb453a3c8..54e3a28a3fdc 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -64,6 +64,8 @@ lib.makeScope pkgs.newScope (self: with self; {
 
     couchbase = callPackage ../development/php-packages/couchbase { };
 
+    ds = callPackage ../development/php-packages/ds { };
+
     event = callPackage ../development/php-packages/event { };
 
     igbinary = callPackage ../development/php-packages/igbinary { };
