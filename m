From: "pkharvey" <kayharvey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcumgr: init at unstable-2022-10-04
Date: Sat, 22 Jul 2023 23:17:59 +0000
Message-ID: <244930.patch.50cdb7d329ea@nixpkgs.nixlore.dev>
In-Reply-To: <244930@nixpkgs.nixlore.dev>
References: <244930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244930/commits/50cdb7d329eabc5af5196bd0a4a53992e3d2335a
X-GitHub-Login: pkharvey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/tools/admin/mcumgr/default.nix | 34 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/admin/mcumgr/default.nix

diff --git a/pkgs/tools/admin/mcumgr/default.nix b/pkgs/tools/admin/mcumgr/default.nix
new file mode 100644
index 000000000000..9a29c0257724
--- /dev/null
+++ b/pkgs/tools/admin/mcumgr/default.nix
@@ -0,0 +1,34 @@
+{ lib, buildGoModule, fetchFromGitHub, testers, mcumgr }:
+
+buildGoModule rec {
+  pname = "mcumgr";
+  version = "unstable-2022-10-04";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "mynewt-mcumgr-cli";
+    rev = "5c56bd24066c780aad5836429bfa2ecc4f9a944c";
+    hash = "sha256-WyaDnCRyZRwOkZyzNp1ouhNY5HuAvU6U3yUjiB5m+uE=";
+  };
+
+  vendorHash = "sha256-EPwV47zeBqxQPtD9QeQTKB64PmMt4HYseg38cI/owwE=";
+
+  postPatch = ''
+    substituteInPlace mcumgr/mcumgr.go \
+      --replace 'VersionString: "0.0.0-dev"' 'VersionString: "${version}"'
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = mcumgr;
+    command = "mcumgr version";
+    inherit version;
+  };
+
+  meta = {
+    description = "Tool to communicate with and manage remote devices running an mcumgr server";
+    homepage = "https://github.com/apache/mynewt-mcumgr-cli/";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pkharvey ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5d2853b39d6..b6a2adde9f2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1776,6 +1776,8 @@ with pkgs;
 
   mbidled = callPackage ../tools/networking/mbidled { };
 
+  mcumgr = callPackage ../tools/admin/mcumgr { };
+
   metapixel = callPackage ../tools/graphics/metapixel { };
 
   memos = callPackage ../servers/memos { };
