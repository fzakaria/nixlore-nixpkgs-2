From: "Bartosz Stebel" <bartoszstebel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Tue, 25 May 2021 13:30:13 +0000
Message-ID: <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378/commits/b6be19a3de255ba6d9d40fd9e390231807dbdc50
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/cockroachdb/default.nix | 76 ++++--------------------
 pkgs/servers/sql/cockroachdb/generic.nix | 63 ++++++++++++++++++++
 pkgs/servers/sql/cockroachdb/gopkg.nix   | 71 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  7 ++-
 4 files changed, 151 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/servers/sql/cockroachdb/generic.nix
 create mode 100644 pkgs/servers/sql/cockroachdb/gopkg.nix

diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
index 2026ad05f3ff..6c8e226f1252 100644
--- a/pkgs/servers/sql/cockroachdb/default.nix
+++ b/pkgs/servers/sql/cockroachdb/default.nix
@@ -1,70 +1,16 @@
-{ lib, stdenv, buildGoPackage, fetchurl
-, cmake, xz, which, autoconf
-, ncurses6, libedit, libunwind
-, installShellFiles
-, removeReferencesTo, go
-}:
-
 let
-  darwinDeps = [ libunwind libedit ];
-  linuxDeps  = [ ncurses6 ];
-
-  buildInputs = if stdenv.isDarwin then darwinDeps else linuxDeps;
-  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];
-
+  warning = ''Upstream support for v20.1 ends on 2021-11-12, please upgrade.
+  cockroachdb_20_2 and cockroachdb_21_1 are available in nixpkgs, see https://www.cockroachlabs.com/docs/v20.2/upgrade-cockroach-version for instructions.'';
 in
-buildGoPackage rec {
-  pname = "cockroach";
-  version = "20.1.8";
-
-  goPackagePath = "github.com/cockroachdb/cockroach";
-
-  src = fetchurl {
-    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
-    sha256 = "0mm3hfr778c7djza8gr1clwa8wca4d3ldh9hlg80avw4x664y5zi";
+self: {
+  cockroachdb_20_1 = self.lib.warn warning (self.callPackage ./gopkg.nix {});
+  cockroachdb_20_2 = self.callPackage ./generic.nix {
+    version = "20.2.14";
+    sha256 = "1s3dpbklgk08fpyq1x99pmjyw1qgl4v617cxd5axk52ah0gdh1rv";
   };
-
-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [ "-Wno-error=deprecated-copy" "-Wno-error=redundant-move" "-Wno-error=pessimizing-move" ];
-
-  inherit nativeBuildInputs buildInputs;
-
-  buildPhase = ''
-    runHook preBuild
-    cd $NIX_BUILD_TOP/go/src/${goPackagePath}
-    patchShebangs .
-    make buildoss
-    cd src/${goPackagePath}
-    for asset in man autocomplete; do
-      ./cockroachoss gen $asset
-    done
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D cockroachoss $out/bin/cockroach
-    installShellCompletion cockroach.bash
-
-    mkdir -p $man/share/man
-    cp -r man $man/share/man
-
-    runHook postInstall
-  '';
-
-  outputs = [ "out" "man" ];
-
-  # fails with `GOFLAGS=-trimpath`
-  allowGoReference = true;
-  preFixup = ''
-    find $out -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${go} '{}' +
-  '';
-
-  meta = with lib; {
-    homepage    = "https://www.cockroachlabs.com";
-    description = "A scalable, survivable, strongly-consistent SQL database";
-    license     = licenses.bsl11;
-    platforms   = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
-    maintainers = with maintainers; [ rushmorem thoughtpolice ];
+  cockroachdb_21_1 = self.callPackage ./generic.nix {
+    version = "21.1.7";
+    sha256 = "1br9139glgy954zjlgznc7ss9x19ssvm8lcm7w5037k1gnhdgiha";
   };
 }
+
diff --git a/pkgs/servers/sql/cockroachdb/generic.nix b/pkgs/servers/sql/cockroachdb/generic.nix
new file mode 100644
index 000000000000..26f374444b74
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/generic.nix
@@ -0,0 +1,63 @@
+{ lib, stdenv, buildGoModule, fetchurl
+, cmake, xz, which, autoconf
+, ncurses6, libedit, libunwind
+, installShellFiles
+, removeReferencesTo, go
+, version, sha256
+}:
+
+buildGoModule rec {
+  pname = "cockroach";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
+    inherit sha256;
+  };
+  vendorSha256 = null;
+
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [ "-Wno-error=deprecated-copy" "-Wno-error=redundant-move" "-Wno-error=pessimizing-move" ];
+
+  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];
+  buildInputs = if stdenv.isDarwin then [ libunwind libedit ] else [ ncurses6 ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+  buildPhase = ''
+    runHook preBuild
+    make buildoss
+    cd src/github.com/cockroachdb/cockroach
+    for asset in man autocomplete; do
+      ./cockroachoss gen $asset
+    done
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D cockroachoss $out/bin/cockroach
+    installShellCompletion cockroach.bash
+
+    installManPage man/man1/*
+
+    runHook postInstall
+  '';
+
+  outputs = [ "out" "man" ];
+
+  # fails with `GOFLAGS=-trimpath`
+  allowGoReference = true;
+  preFixup = ''
+    find $out -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${go} '{}' +
+  '';
+
+  meta = with lib; {
+    homepage    = "https://www.cockroachlabs.com";
+    description = "A scalable, survivable, strongly-consistent SQL database";
+    license     = licenses.bsl11;
+    platforms   = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ rushmorem thoughtpolice turion ];
+  };
+}
diff --git a/pkgs/servers/sql/cockroachdb/gopkg.nix b/pkgs/servers/sql/cockroachdb/gopkg.nix
new file mode 100644
index 000000000000..da8f1989a56b
--- /dev/null
+++ b/pkgs/servers/sql/cockroachdb/gopkg.nix
@@ -0,0 +1,71 @@
+# old way of building cockroach with go packages
+{ lib, stdenv, buildGoPackage, fetchurl
+, cmake, xz, which, autoconf
+, ncurses6, libedit, libunwind
+, installShellFiles
+, removeReferencesTo, go
+}:
+
+let
+  darwinDeps = [ libunwind libedit ];
+  linuxDeps  = [ ncurses6 ];
+
+  buildInputs = if stdenv.isDarwin then darwinDeps else linuxDeps;
+  nativeBuildInputs = [ installShellFiles cmake xz which autoconf ];
+
+in
+buildGoPackage rec {
+  pname = "cockroach";
+  version = "20.1.17";
+
+  goPackagePath = "github.com/cockroachdb/cockroach";
+
+  src = fetchurl {
+    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
+    sha256 = "0rq3qc7pm1j6wsc48zwd5ij2mbyangrb7z1l3knbsk9l93qkqnnd";
+  };
+
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isGNU [ "-Wno-error=deprecated-copy" "-Wno-error=redundant-move" "-Wno-error=pessimizing-move" ];
+
+  inherit nativeBuildInputs buildInputs;
+
+  buildPhase = ''
+    runHook preBuild
+    cd $NIX_BUILD_TOP/go/src/${goPackagePath}
+    patchShebangs .
+    make buildoss
+    cd src/${goPackagePath}
+    for asset in man autocomplete; do
+      ./cockroachoss gen $asset
+    done
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D cockroachoss $out/bin/cockroach
+    installShellCompletion cockroach.bash
+
+    mkdir -p $man/share/man
+    cp -r man $man/share/man
+
+    runHook postInstall
+  '';
+
+  outputs = [ "out" "man" ];
+
+  # fails with `GOFLAGS=-trimpath`
+  allowGoReference = true;
+  preFixup = ''
+    find $out -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${go} '{}' +
+  '';
+
+  meta = with lib; {
+    homepage    = "https://www.cockroachlabs.com";
+    description = "A scalable, survivable, strongly-consistent SQL database";
+    license     = licenses.bsl11;
+    platforms   = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
+    maintainers = with maintainers; [ rushmorem thoughtpolice turion ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 496788f6e53e..086a205d1611 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21499,7 +21499,12 @@ with pkgs;
 
   cpustat = callPackage ../os-specific/linux/cpustat { };
 
-  cockroachdb = callPackage ../servers/sql/cockroachdb { };
+  inherit (import ../servers/sql/cockroachdb pkgs)
+    cockroachdb_20_1
+    cockroachdb_20_2
+    cockroachdb_21_1
+  ;
+  cockroachdb = cockroachdb_20_1;
 
   conky = callPackage ../os-specific/linux/conky ({
     lua = lua5_3_compat;
