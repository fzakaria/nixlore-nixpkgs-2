From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] canl-c: init at 3.0.0-1
Date: Tue, 28 Jun 2022 10:48:15 +0000
Message-ID: <179438.patch.4164d43ee302@nixpkgs.nixlore.dev>
In-Reply-To: <179438@nixpkgs.nixlore.dev>
References: <179438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179438/commits/4164d43ee302e3d07881bd51a195f1db6e7cb273
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/canl-c/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/libraries/canl-c/default.nix

diff --git a/pkgs/development/libraries/canl-c/default.nix b/pkgs/development/libraries/canl-c/default.nix
new file mode 100644
index 000000000000..ed1efa901233
--- /dev/null
+++ b/pkgs/development/libraries/canl-c/default.nix
@@ -0,0 +1,43 @@
+{ lib, stdenv, fetchFromGitHub
+, perl, libtool, bison, texlive, pkg-config
+, c-ares, openssl, libkrb5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "canl-c";
+  version = "3.0.0-1";
+
+  src = fetchFromGitHub {
+    owner = "CESNET";
+    repo = pname;
+    rev = "emi-canl-c_R_3_0_0_1";
+    sha256 = "sha256-2kivggoM0jCRm+YfaQRBFl4NmyPDmQQAHRg8sezDa7c=";
+  };
+
+  postPatch = ''
+    patchShebangs ./configure ./src/*.pl
+  '';
+
+  nativeBuildInputs = [
+    perl
+    libtool
+    bison
+    pkg-config
+    (texlive.combine { inherit (texlive) scheme-tetex lastpage multirow; })
+  ];
+
+  buildInputs = [ c-ares openssl libkrb5 ];
+
+  configureFlags = [ "--root=/" ];
+  setOutputFlags = false;
+
+  outputs = [ "out" "dev" "doc" ];
+
+  meta = with lib; {
+    description = "Common Authentication library - bindings for C";
+    homepage = "https://github.com/CESNET/canl-c";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ dandellion ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 233ae5c9a2bd..2a81ab88e621 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16951,6 +16951,8 @@ with pkgs;
 
   ormolu = haskellPackages.ormolu.bin;
 
+  canl-c = callPackage ../development/libraries/canl-c { };
+
   capnproto = callPackage ../development/libraries/capnproto { };
 
   capnproto-java = callPackage ../development/tools/capnproto-java { };
