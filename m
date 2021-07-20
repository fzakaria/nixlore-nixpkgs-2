From: "Pacman99" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libetebase: init at v0.5.0
Date: Tue, 20 Jul 2021 01:30:02 +0000
Message-ID: <130686.patch.7f4f37a0e2b4@nixpkgs.nixlore.dev>
In-Reply-To: <130686@nixpkgs.nixlore.dev>
References: <130686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130686/commits/7f4f37a0e2b42583d1a9811ce2e97c13bd147c04
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../libraries/libetebase/default.nix          | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/libraries/libetebase/default.nix

diff --git a/pkgs/development/libraries/libetebase/default.nix b/pkgs/development/libraries/libetebase/default.nix
new file mode 100644
index 000000000000..aff75edabd73
--- /dev/null
+++ b/pkgs/development/libraries/libetebase/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, rustPlatform
+, pkg-config
+, openssl
+, fetchFromGitHub
+}:
+stdenv.mkDerivation rec {
+  pname = "libetebase";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "etesync";
+    repo = "libetebase";
+    rev = "v${version}";
+    sha256 = "0r6404lgaawwkEsF3HNB+eSJ+nkEeUHUiIKUNxFDAGc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    sha256 = "0w04n78b9vjsd1vaz1yrqwr3s7a38qag09qsqc71rvbsar2rmzwz";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ] ++ (with rustPlatform; [
+    cargoSetupHook
+    rust.cargo
+  ]);
+
+  buildInputs = [
+    openssl
+  ];
+
+  checkInputs = with rustPlatform; [
+    cargoCheckHook
+  ];
+
+  installFlags = [ "PREFIX=$out" ];
+
+  postInstall = ''
+    # For references in evolution-etesync
+    mkdir -p $out/include
+    ln -s $out/include/etebase/etebase.h $out/include/etebase.h
+    ln -s $out/lib/libetebase.so $out/lib/libetebase.so.0
+  '';
+
+  meta = with lib; {
+    description = "A C library for Etebase";
+    homepage = "https://github.com/etesync/libetebase/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ pacman99 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5024a4d8d3a..bd652c5a9253 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16379,6 +16379,8 @@ in
 
   libelfin = callPackage ../development/libraries/libelfin { };
 
+  libetebase = callPackage ../development/libraries/libetebase { };
+
   libetpan = callPackage ../development/libraries/libetpan { };
 
   libexecinfo = callPackage ../development/libraries/libexecinfo { };
