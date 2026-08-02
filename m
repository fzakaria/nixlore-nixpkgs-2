From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aria2-next: init at 3.1.4
Date: Sun, 02 Aug 2026 12:18:10 +0000
Message-ID: <548401.patch.42a0e900169f@nixpkgs.nixlore.dev>
In-Reply-To: <548401@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401/commits/42a0e900169f3e5ad827655662247237e64d714f
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AnInsomniacy/aria2-next/releases/tag/v3.1.4
---
 pkgs/by-name/ar/aria2-next/package.nix | 88 ++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ar/aria2-next/package.nix

diff --git a/pkgs/by-name/ar/aria2-next/package.nix b/pkgs/by-name/ar/aria2-next/package.nix
new file mode 100644
index 000000000000..75fb253be813
--- /dev/null
+++ b/pkgs/by-name/ar/aria2-next/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  perl,
+  makeWrapper,
+  installShellFiles,
+  cacert,
+  versionCheckHook,
+  nixosTests,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aria2-next";
+  version = "3.1.4";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AnInsomniacy";
+    repo = "aria2-next";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pV+Kg8RuknMtjB5cH+afp53LzvAyY9aCKs8uasc0V5U=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    perl
+    makeWrapper
+    installShellFiles
+    cacert
+  ];
+
+  postPatch = ''
+    # Force lib/ install dir for vendored deps
+    substituteInPlace cmake/superbuild/Dependencies.cmake \
+      --replace-fail \
+        '-DCMAKE_POSITION_INDEPENDENT_CODE=ON)' \
+        '-DCMAKE_POSITION_INDEPENDENT_CODE=ON
+      -DCMAKE_INSTALL_LIBDIR=lib)'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin ./aria2-next
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    # Set CA cert paths for HTTPS
+    wrapProgram $out/bin/aria2-next \
+      --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+      --set SSL_CERT_DIR "${cacert}/etc/ssl/certs"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru = {
+    tests.aria2-next = nixosTests.aria2-next;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/AnInsomniacy/aria2-next";
+    changelog = "https://github.com/AnInsomniacy/aria2-next/releases/tag/v${finalAttrs.version}";
+    description = "Aria2 fork with extensive bug fixes and modernized architecture";
+    longDescription = ''
+      Aria2 Next is an actively maintained download engine and the embedded engine used by Rayburst.
+      HTTP, HTTPS, SFTP, Metalink, ED2K, RPC, and libaria2 remain supported.
+      HTTP, HTTPS, SFTP, and Metalink payload transfers use libcurl 8.21 with nghttp2.
+      BitTorrent uses libtorrent-rasterbar 2.1.
+      FTP and the former custom stream protocol stacks have been removed.
+    '';
+    mainProgram = "aria2-next";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ProxyVT ];
+  };
+})
