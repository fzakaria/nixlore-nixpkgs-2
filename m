From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nimPackages.safeseq: init at 1.0.0
Date: Fri, 01 Sep 2023 11:01:47 +0000
Message-ID: <252752.patch.f32f08254e66@nixpkgs.nixlore.dev>
In-Reply-To: <252752@nixpkgs.nixlore.dev>
References: <252752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252752/commits/f32f08254e666f37ed045e66d3a9170e83c73680
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-packages/safeseq/default.nix          | 21 +++++++++++++++++++
 pkgs/top-level/nim-packages.nix               |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/nim-packages/safeseq/default.nix

diff --git a/pkgs/development/nim-packages/safeseq/default.nix b/pkgs/development/nim-packages/safeseq/default.nix
new file mode 100644
index 0000000000000..d2c8a5dfb8467
--- /dev/null
+++ b/pkgs/development/nim-packages/safeseq/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildNimPackage, fetchFromGitHub }:
+buildNimPackage rec {
+  pname = "safeseq";
+
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "avahe-kellenberger";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-JSz2TPrbl5N8l+YDquad78aJMBsx+Lise27cMQKMdAc=";
+  };
+
+
+  meta = with lib;
+    src.meta // {
+      description = "safeseq library for nim";
+      license = [ licenses.gpl2 ];
+      maintainers = [ maintainers.marcusramberg ];
+    };
+}
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index 5527b9a75e58d..640a4c854bfe7 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -96,6 +96,8 @@ lib.makeScope newScope (self:
       inherit (pkgs) rocksdb;
     };
 
+    safeseq = callPackage ../development/nim-packages/safeseq { };
+
     safeset = callPackage ../development/nim-packages/safeset { };
 
     sass = callPackage ../development/nim-packages/sass { };
