From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surrealdb: init at 1.0.0-beta.7
Date: Fri, 16 Sep 2022 04:07:46 +0000
Message-ID: <191443.patch.6f2c9d4c9b04@nixpkgs.nixlore.dev>
In-Reply-To: <191443@nixpkgs.nixlore.dev>
References: <191443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191443/commits/6f2c9d4c9b0467f5685dfa29a0a65bd2e5243539
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/surrealdb/default.nix | 39 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/servers/nosql/surrealdb/default.nix

diff --git a/pkgs/servers/nosql/surrealdb/default.nix b/pkgs/servers/nosql/surrealdb/default.nix
new file mode 100644
index 000000000000..e2b42e5edf2f
--- /dev/null
+++ b/pkgs/servers/nosql/surrealdb/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, pkg-config, openssl, llvmPackages
+, testers, surrealdb
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "surrealdb";
+  version = "1.0.0-beta.7";
+
+  src = fetchFromGitHub {
+    owner = "surrealdb";
+    repo = "surrealdb";
+    rev = "v${version}";
+    hash = "sha256-Zl2ONMmVN+gXnsvTUPH37TIBquu3F1kUsATGHszNO/s=";
+  };
+
+  cargoHash = "sha256-VQlW78NNpJqKOCpOXBmNf37heftWXCIzMpYw+yQdGv4=";
+
+  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+
+  nativeBuildInputs = [
+    pkg-config
+    llvmPackages.clang # needed for librocksdb-sys
+  ];
+
+  buildInputs = [ openssl ];
+
+  passthru.tests.version = testers.testVersion {
+    package = surrealdb;
+    command = "surreal version";
+  };
+
+  meta = with lib; {
+    description = "A scalable, distributed, collaborative, document-graph database, for the realtime web";
+    homepage = "https://surrealdb.com/";
+    mainProgram = "surreal";
+    license = licenses.bsl11;
+    maintainers = with maintainers; [ sikmir ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4922f9595f1..4bed579ac64c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23711,6 +23711,8 @@ with pkgs;
     libtool = darwin.cctools;
   };
 
+  surrealdb = callPackage ../servers/nosql/surrealdb { };
+
   # Fails to compile with boost <= 1.72
   rippled = callPackage ../servers/rippled {
     boost = boost172;
