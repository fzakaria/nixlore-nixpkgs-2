From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] teleport_11: init at 11.3.5
Date: Thu, 23 Feb 2023 14:40:31 +0000
Message-ID: <217852.patch.6f1c82c7f84c@nixpkgs.nixlore.dev>
In-Reply-To: <217852@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852/commits/6f1c82c7f84c97fd94630d3e8a60f3de6f4460cb
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/11.nix      |   8 ++
 pkgs/servers/teleport/12.nix      |   8 ++
 pkgs/servers/teleport/default.nix | 159 ----------------------------
 pkgs/servers/teleport/generic.nix | 165 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |   6 +-
 5 files changed, 186 insertions(+), 160 deletions(-)
 create mode 100644 pkgs/servers/teleport/11.nix
 create mode 100644 pkgs/servers/teleport/12.nix
 delete mode 100644 pkgs/servers/teleport/default.nix
 create mode 100644 pkgs/servers/teleport/generic.nix

diff --git a/pkgs/servers/teleport/11.nix b/pkgs/servers/teleport/11.nix
new file mode 100644
index 000000000000..ee6758053cc9
--- /dev/null
+++ b/pkgs/servers/teleport/11.nix
@@ -0,0 +1,8 @@
+{ callPackage, ... }@args:
+callPackage ./generic.nix ({
+  version = "11.3.5";
+  hash = "sha256-/InWly0jCiPBlgM/qgS6ErMv7Hhg5PW9sldda1oaUIg=";
+  vendorHash = "sha256-NkiFLEHBNjxUOSuAlVugAV14yCCo3z6yhX7LZQFKhvA=";
+  cargoHash = "sha256-02qo6i6GuRAYKDKA7k2hDq2O6ayEQbeGhFS2g3b9Wuo=";
+  yarnHash = "sha256-kvnVmDZ/jISaaS97KM0WbPJU7Y8XWOeHrDLT0iXRyfc=";
+} // builtins.removeAttrs args [ "callPackage" ])
diff --git a/pkgs/servers/teleport/12.nix b/pkgs/servers/teleport/12.nix
new file mode 100644
index 000000000000..1182df971481
--- /dev/null
+++ b/pkgs/servers/teleport/12.nix
@@ -0,0 +1,8 @@
+{ callPackage, ... }@args:
+callPackage ./generic.nix ({
+  version = "12.0.2";
+  hash = "sha256-9RD4ETQEXnj3d5YID3f3BghwitdqfcDgNhsk8ixWTW4=";
+  vendorHash = "sha256-2sOELuMyg7w/rhnWvnwDiUOsjUfb56JdAbrTGKvGnjs=";
+  cargoHash = "sha256-1ScU5ywq8vz1sWHW2idBsWcB1Xs+aylukBm96dKrwL4=";
+  yarnHash = "sha256-ItRi5EkYrwNB1MIf9l3yyK1BX6vNpL2+H1BlN3Evibg=";
+} // builtins.removeAttrs args [ "callPackage" ])
diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
deleted file mode 100644
index 5a714480db3b..000000000000
--- a/pkgs/servers/teleport/default.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{ lib
-, buildGoModule
-, rustPlatform
-, fetchFromGitHub
-, fetchYarnDeps
-, makeWrapper
-, symlinkJoin
-, CoreFoundation
-, AppKit
-, libfido2
-, nodejs
-, openssl
-, pkg-config
-, protobuf
-, Security
-, stdenv
-, xdg-utils
-, yarn
-, yarn2nix-moretea
-, nixosTests
-
-, withRdpClient ? true
-}:
-let
-  # This repo has a private submodule "e" which fetchgit cannot handle without failing.
-  src = fetchFromGitHub {
-    owner = "gravitational";
-    repo = "teleport";
-    rev = "v${version}";
-    hash = "sha256-9RD4ETQEXnj3d5YID3f3BghwitdqfcDgNhsk8ixWTW4=";
-  };
-  version = "12.0.2";
-
-  rdpClient = rustPlatform.buildRustPackage rec {
-    pname = "teleport-rdpclient";
-    cargoHash = "sha256-1ScU5ywq8vz1sWHW2idBsWcB1Xs+aylukBm96dKrwL4=";
-    inherit version src;
-
-    buildAndTestSubdir = "lib/srv/desktop/rdp/rdpclient";
-
-    buildInputs = [ openssl ]
-      ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
-    nativeBuildInputs = [ pkg-config ];
-
-    # https://github.com/NixOS/nixpkgs/issues/161570 ,
-    # buildRustPackage sets strictDeps = true;
-    nativeCheckInputs = buildInputs;
-
-    OPENSSL_NO_VENDOR = "1";
-
-    postInstall = ''
-      mkdir -p $out/include
-      cp ${buildAndTestSubdir}/librdprs.h $out/include/
-    '';
-  };
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
-    hash = "sha256-ItRi5EkYrwNB1MIf9l3yyK1BX6vNpL2+H1BlN3Evibg=";
-  };
-
-  webassets = stdenv.mkDerivation {
-    pname = "teleport-webassets";
-    inherit src version;
-
-    nativeBuildInputs = [
-      nodejs
-      yarn
-      yarn2nix-moretea.fixup_yarn_lock
-    ];
-
-    configurePhase = ''
-      export HOME=$(mktemp -d)
-    '';
-
-    buildPhase = ''
-      yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
-      fixup_yarn_lock yarn.lock
-
-      yarn install --offline \
-        --frozen-lockfile \
-        --ignore-engines --ignore-scripts
-      patchShebangs .
-
-      yarn build-ui-oss
-    '';
-
-    installPhase = ''
-      mkdir -p $out
-      cp -R webassets/. $out
-    '';
-  };
-in
-buildGoModule rec {
-  pname = "teleport";
-
-  inherit src version;
-  vendorHash = "sha256-2sOELuMyg7w/rhnWvnwDiUOsjUfb56JdAbrTGKvGnjs=";
-  proxyVendor = true;
-
-  subPackages = [ "tool/tbot" "tool/tctl" "tool/teleport" "tool/tsh" ];
-  tags = [ "libfido2" "webassets_embed" ]
-    ++ lib.optional withRdpClient "desktop_access_rdp";
-
-  buildInputs = [ openssl libfido2 ]
-    ++ lib.optionals (stdenv.isDarwin && withRdpClient) [ CoreFoundation Security AppKit ];
-  nativeBuildInputs = [ makeWrapper pkg-config ];
-
-  patches = [
-    # https://github.com/NixOS/nixpkgs/issues/120738
-    ./tsh.patch
-    # https://github.com/NixOS/nixpkgs/issues/132652
-    ./test.patch
-    ./0001-fix-add-nix-path-to-exec-env.patch
-    ./rdpclient.patch
-  ];
-
-  # Reduce closure size for client machines
-  outputs = [ "out" "client" ];
-
-  preBuild = ''
-    cp -r ${webassets} webassets
-  '' + lib.optionalString withRdpClient ''
-    ln -s ${rdpClient}/lib/* lib/
-    ln -s ${rdpClient}/include/* lib/srv/desktop/rdp/rdpclient/
-  '';
-
-  # Multiple tests fail in the build sandbox
-  # due to trying to spawn nixbld's shell (/noshell), etc.
-  doCheck = false;
-
-  postInstall = ''
-    mkdir -p $client/bin
-    mv {$out,$client}/bin/tsh
-    # make xdg-open overrideable at runtime
-    wrapProgram $client/bin/tsh --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
-    ln -s {$client,$out}/bin/tsh
-  '';
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    $out/bin/tsh version | grep ${version} > /dev/null
-    $client/bin/tsh version | grep ${version} > /dev/null
-    $out/bin/tbot version | grep ${version} > /dev/null
-    $out/bin/tctl version | grep ${version} > /dev/null
-    $out/bin/teleport version | grep ${version} > /dev/null
-  '';
-
-  passthru.tests = nixosTests.teleport;
-
-  meta = with lib; {
-    description = "Certificate authority and access plane for SSH, Kubernetes, web applications, and databases";
-    homepage = "https://goteleport.com/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ sigma tomberek freezeboy ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
new file mode 100644
index 000000000000..a811204e09ab
--- /dev/null
+++ b/pkgs/servers/teleport/generic.nix
@@ -0,0 +1,165 @@
+{ lib
+, buildGoModule
+, rustPlatform
+, fetchFromGitHub
+, fetchYarnDeps
+, makeWrapper
+, symlinkJoin
+, CoreFoundation
+, AppKit
+, libfido2
+, nodejs
+, openssl
+, pkg-config
+, protobuf
+, Security
+, stdenv
+, xdg-utils
+, yarn
+, yarn2nix-moretea
+, nixosTests
+
+, withRdpClient ? true
+
+, version
+, hash
+, vendorHash
+, cargoHash
+, yarnHash
+}:
+let
+  # This repo has a private submodule "e" which fetchgit cannot handle without failing.
+  src = fetchFromGitHub {
+    owner = "gravitational";
+    repo = "teleport";
+    rev = "v${version}";
+    inherit hash;
+  };
+  inherit version;
+
+  rdpClient = rustPlatform.buildRustPackage rec {
+    pname = "teleport-rdpclient";
+    inherit cargoHash;
+    inherit version src;
+
+    buildAndTestSubdir = "lib/srv/desktop/rdp/rdpclient";
+
+    buildInputs = [ openssl ]
+      ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
+    nativeBuildInputs = [ pkg-config ];
+
+    # https://github.com/NixOS/nixpkgs/issues/161570 ,
+    # buildRustPackage sets strictDeps = true;
+    nativeCheckInputs = buildInputs;
+
+    OPENSSL_NO_VENDOR = "1";
+
+    postInstall = ''
+      mkdir -p $out/include
+      cp ${buildAndTestSubdir}/librdprs.h $out/include/
+    '';
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = yarnHash;
+  };
+
+  webassets = stdenv.mkDerivation {
+    pname = "teleport-webassets";
+    inherit src version;
+
+    nativeBuildInputs = [
+      nodejs
+      yarn
+      yarn2nix-moretea.fixup_yarn_lock
+    ];
+
+    configurePhase = ''
+      export HOME=$(mktemp -d)
+    '';
+
+    buildPhase = ''
+      yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
+      fixup_yarn_lock yarn.lock
+
+      yarn install --offline \
+        --frozen-lockfile \
+        --ignore-engines --ignore-scripts
+      patchShebangs .
+
+      yarn build-ui-oss
+    '';
+
+    installPhase = ''
+      mkdir -p $out
+      cp -R webassets/. $out
+    '';
+  };
+in
+buildGoModule rec {
+  pname = "teleport";
+
+  inherit src version;
+  inherit vendorHash;
+  proxyVendor = true;
+
+  subPackages = [ "tool/tbot" "tool/tctl" "tool/teleport" "tool/tsh" ];
+  tags = [ "libfido2" "webassets_embed" ]
+    ++ lib.optional withRdpClient "desktop_access_rdp";
+
+  buildInputs = [ openssl libfido2 ]
+    ++ lib.optionals (stdenv.isDarwin && withRdpClient) [ CoreFoundation Security AppKit ];
+  nativeBuildInputs = [ makeWrapper pkg-config ];
+
+  patches = [
+    # https://github.com/NixOS/nixpkgs/issues/120738
+    ./tsh.patch
+    # https://github.com/NixOS/nixpkgs/issues/132652
+    ./test.patch
+    ./0001-fix-add-nix-path-to-exec-env.patch
+    ./rdpclient.patch
+  ];
+
+  # Reduce closure size for client machines
+  outputs = [ "out" "client" ];
+
+  preBuild = ''
+    cp -r ${webassets} webassets
+  '' + lib.optionalString withRdpClient ''
+    ln -s ${rdpClient}/lib/* lib/
+    ln -s ${rdpClient}/include/* lib/srv/desktop/rdp/rdpclient/
+  '';
+
+  # Multiple tests fail in the build sandbox
+  # due to trying to spawn nixbld's shell (/noshell), etc.
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $client/bin
+    mv {$out,$client}/bin/tsh
+    # make xdg-open overrideable at runtime
+    wrapProgram $client/bin/tsh --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+    ln -s {$client,$out}/bin/tsh
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/tsh version | grep ${version} > /dev/null
+    $client/bin/tsh version | grep ${version} > /dev/null
+    $out/bin/tbot version | grep ${version} > /dev/null
+    $out/bin/tctl version | grep ${version} > /dev/null
+    $out/bin/teleport version | grep ${version} > /dev/null
+  '';
+
+  passthru.tests = nixosTests.teleport;
+
+  meta = with lib; {
+    description = "Certificate authority and access plane for SSH, Kubernetes, web applications, and databases";
+    homepage = "https://goteleport.com/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sigma tomberek freezeboy ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e10d2ee250f5..631da35aff00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12515,9 +12515,13 @@ with pkgs;
 
   telegraf = callPackage ../servers/monitoring/telegraf { };
 
-  teleport = callPackage ../servers/teleport {
+  teleport_11 = callPackage ../servers/teleport/11.nix {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security AppKit;
   };
+  teleport_12 = callPackage ../servers/teleport/12.nix {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security AppKit;
+  };
+  teleport = teleport_12;
 
   telepresence = callPackage ../tools/networking/telepresence {
     pythonPackages = python3Packages;
