From: "Sebastian Wendel" <nix@sourceindex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nimPackages.result: init
Date: Fri, 21 Oct 2022 15:11:05 +0000
Message-ID: <197076.patch.281abec099e7@nixpkgs.nixlore.dev>
In-Reply-To: <197076@nixpkgs.nixlore.dev>
References: <197076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197076/commits/281abec099e7004e7767198f51aec62a1932e044
X-GitHub-Login: SebastianWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/nim-result/default.nix | 8 ++++++++
 pkgs/top-level/nim-packages.nix                      | 2 ++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/development/nim-packages/nim-result/default.nix

diff --git a/pkgs/development/nim-packages/nim-result/default.nix b/pkgs/development/nim-packages/nim-result/default.nix
new file mode 100644
index 000000000000..af1d4ab72068
--- /dev/null
+++ b/pkgs/development/nim-packages/nim-result/default.nix
@@ -0,0 +1,8 @@
+{ fetchFromGitHub }:
+
+fetchFromGitHub {
+  owner = "arnetheduck";
+  repo = "nim-result";
+  rev = "bd668d16efbc41db8b3d8fa2142a444b0a7e5876";
+  hash = "sha256-I/0Om+nV7Dn1m+hYJHbssT6/gDNExl34oN2AUZWlEy4=";
+}
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index a666177a92f1..85140f4155b0 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -58,6 +58,8 @@ lib.makeScope newScope (self:
 
     regex = callPackage ../development/nim-packages/regex { };
 
+    result = callPackage ../development/nim-packages/nim-result { };
+
     rocksdb = callPackage ../development/nim-packages/rocksdb {
       inherit (pkgs) rocksdb;
     };
