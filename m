From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rizin: init at unstable-2021-01-13
Date: Wed, 13 Jan 2021 18:56:39 +0000
Message-ID: <109305.patch.09cfcfe2d405@nixpkgs.nixlore.dev>
In-Reply-To: <109305@nixpkgs.nixlore.dev>
References: <109305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109305/commits/09cfcfe2d405b00aa766a5d9a92ebaf564e7e482
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 .../tools/analysis/rizin/default.nix          | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/rizin/default.nix

diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
new file mode 100644
index 000000000000..9f20472d3fcb
--- /dev/null
+++ b/pkgs/development/tools/analysis/rizin/default.nix
@@ -0,0 +1,52 @@
+{ stdenv
+, fetchFromGitHub
+, ninja, meson
+, libzip, openssl, xxHash, zlib
+}:
+
+stdenv.mkDerivation {
+  pname = "rizin";
+  version = "unstable-2021-01-13";
+
+  src = fetchFromGitHub {
+    owner = "rizinorg";
+    repo = "rizin";
+    rev = "ca2471ae9596176c656f065ed74c480f13784e1b";
+    sha256 = "0qigy1px0jy74c5ig73dc2fqjcy6vcy76i25dx9r3as6zfpkkaxj";
+  };
+
+  postPatch = let
+    capstone = fetchFromGitHub {
+      owner = "aquynh";
+      repo = "capstone";
+      # version from $sourceRoot/shlr/Makefile
+      rev = "4.0.2";
+      sha256 = "0y5g74yjyliciawpn16zhdwya7bd3d7b1cccpcccc2wg8vni1k2w";
+    };
+  in ''
+    mkdir -p build/shlr
+    cp -r ${capstone} capstone-${capstone.rev}
+    chmod -R +w capstone-${capstone.rev}
+    tar -czvf shlr/capstone-${capstone.rev}.tar.gz capstone-${capstone.rev}
+  '';
+
+  configureFlags = [
+    "--with-syszip"
+    "--with-sysxxhash"
+    "--with-openssl"
+  ];
+
+  enableParallelBuilding = true;
+
+  buildInputs = [ openssl zlib ];
+
+  propagatedBuildInputs = [ libzip xxHash ];
+
+  meta = {
+    description = "unix-like reverse engineering framework and commandline tools";
+    homepage = "https://rizin.re/";
+    license = stdenv.lib.licenses.lgpl3Only;
+    maintainers = with stdenv.lib.maintainers; [ pamplemousse ];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3158d657fab3..7055708fc73b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12236,6 +12236,8 @@ in
     lua = lua5;
   } // (config.radare or {}))) radare2 r2-for-cutter;
 
+  rizin = callPackage ../development/tools/analysis/rizin { };
+
   radare2-cutter = libsForQt515.callPackage ../development/tools/analysis/radare2/cutter.nix { };
 
   ragel = ragelStable;
