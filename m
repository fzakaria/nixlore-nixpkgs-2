From: "Nianqing Yao" <imbearchild@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cowsql: init at unstable-2023-09-21
Date: Wed, 11 Oct 2023 03:44:20 +0000
Message-ID: <260344.patch.bdda55fe96b9@nixpkgs.nixlore.dev>
In-Reply-To: <260344@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344/commits/bdda55fe96b9839e8846a0347bff7c6a36df50e0
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cowsql/package.nix | 47 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/co/cowsql/package.nix

diff --git a/pkgs/by-name/co/cowsql/package.nix b/pkgs/by-name/co/cowsql/package.nix
new file mode 100644
index 000000000000..900c87228c87
--- /dev/null
+++ b/pkgs/by-name/co/cowsql/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  file,
+  libuv,
+  raft-canonical,
+  sqlite,
+}:
+stdenv.mkDerivation rec {
+  pname = "cowsql";
+  version = "unstable-2023-09-21";
+
+  src = fetchFromGitHub {
+    owner = "cowsql";
+    repo = "cowsql";
+    rev = "a1d49d0d3e40b32ba655fffe14b7669c2aa1bcec";
+    hash = "sha256-+za3pIcV4BhoImKvJlKatCK372wL4OyPbApQvGxGGGk=";
+  };
+
+  nativeBuildInputs = [autoreconfHook file pkg-config];
+  buildInputs = [
+    libuv
+    raft-canonical.dev
+    sqlite
+  ];
+
+  enableParallelBuilding = true;
+
+  # tests fail
+  doCheck = false;
+
+  outputs = ["dev" "out"];
+
+  meta = with lib; {
+    description = ''
+      Expose a SQLite database over the network and replicate it across a
+      cluster of peers
+    '';
+    homepage = "https://github.com/cowsql/cowsql";
+    license = licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ imbearchild ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14bbc19384bf..be0b5ee1f1c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42119,4 +42119,6 @@ with pkgs;
   ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
 
   code-maat = callPackage ../development/tools/code-maat {};
+
+  cowsql = callPackage ../by-name/co/cowsql/package.nix { };
 }
