From: "Parasrah" <git@parasrah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir-ls: init at 0.5.0
Date: Sat, 05 Sep 2020 17:36:58 +0000
Message-ID: <97245.patch.5808e563f77a@nixpkgs.nixlore.dev>
In-Reply-To: <97245@nixpkgs.nixlore.dev>
References: <97245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97245/commits/5808e563f77a592f4d926891c1fb82ae2e69c313
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/elixir-ls/default.nix | 44 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/tools/elixir-ls/default.nix

diff --git a/pkgs/development/tools/elixir-ls/default.nix b/pkgs/development/tools/elixir-ls/default.nix
new file mode 100644
index 000000000000..5168a8385e81
--- /dev/null
+++ b/pkgs/development/tools/elixir-ls/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchurl, unzip, lib }:
+
+stdenv.mkDerivation rec {
+  pname = "elixir-ls";
+  version = "0.5.0";
+
+  targetPath = "$out/bin";
+
+  src = fetchurl {
+    url = "https://github.com/elixir-lsp/elixir-ls/releases/download/v${version}/elixir-ls.zip";
+    sha256 = "009g6pg13ngdik9yd5s141v5x8w4yzi7288zyzfszshwqpai8sfz";
+  };
+
+  nativeBuildInputs = [
+    unzip
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p ${targetPath}
+    ${unzip}/bin/unzip ${src} -d ${targetPath}
+    rm ${targetPath}/*.bat
+    mv ${targetPath}/debugger.sh ${targetPath}/elixir_ls_debugger.sh
+    mv ${targetPath}/language_server.sh ${targetPath}/elixir_ls_server.sh
+    mv ${targetPath}/launch.sh ${targetPath}/elixir_ls_launch.sh
+  '';
+
+  postFixup = ''
+    ls ${targetPath}
+    substituteInPlace ${targetPath}/elixir_ls_server.sh \
+      --replace 'exec "''${dir}/launch.sh"' 'exec "''${dir}/elixir_ls_launch.sh"'
+
+    substituteInPlace ${targetPath}/elixir_ls_debugger.sh \
+      --replace 'exec "''${dir}/launch.sh"' 'exec "''${dir}/elixir_ls_launch.sh"'
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/elixir-lsp/elixir-ls";
+    description = "A frontend-independent IDE \"smartness\" server for Elixir. Implements the \"Language Server Protocol\" standard and provides debugger support via the \"Debug Adapter Protocol\"";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ parasrah ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a5414477e9d..e2c41cf7ec2f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -196,6 +196,8 @@ in
 
   eclipse-mat = callPackage ../development/tools/eclipse-mat { };
 
+  elixir-ls = callPackage ../development/tools/elixir-ls { };
+
   glade = callPackage ../development/tools/glade { };
 
   hobbes = callPackage ../development/tools/hobbes { };
