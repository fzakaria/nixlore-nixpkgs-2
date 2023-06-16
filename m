From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-manager: init at 2.1.2
Date: Fri, 16 Jun 2023 15:25:45 +0000
Message-ID: <238105.patch.d0a3765cd40d@nixpkgs.nixlore.dev>
In-Reply-To: <238105@nixpkgs.nixlore.dev>
References: <238105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238105/commits/d0a3765cd40d2d0aa1ae65eae3a78a64ddbf052e
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-credential-manager/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/version-management/git-credential-manager/default.nix

diff --git a/pkgs/applications/version-management/git-credential-manager/default.nix b/pkgs/applications/version-management/git-credential-manager/default.nix
new file mode 100644
index 000000000000..ded1e1a03b71
--- /dev/null
+++ b/pkgs/applications/version-management/git-credential-manager/default.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, autoPatchelfHook, fetchurl, dpkg, makeWrapper, fontconfig, zlib, libcxx, icu, openssl, libX11, libICE, libSM }:
+
+stdenv.mkDerivation rec {
+  pname = "git-credential-manager";
+  version = "2.1.2";
+
+  src = fetchurl {
+    url = "https://github.com/git-ecosystem/git-credential-manager/releases/download/v${version}/gcm-linux_amd64.${version}.deb";
+    sha256 = "sha256-H9VSlY2+MDgUTucttr5mVz+CNrDGhruE1sD5cbKrBqQ=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook dpkg makeWrapper ];
+  sourceRoot = ".";
+  unpackCmd = "dpkg-deb -x $src .";
+
+  buildInputs = [
+    fontconfig
+    zlib
+    libcxx
+    icu
+    openssl
+    libX11
+    libICE
+    libSM
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp -R "usr/local/share" "$out/share"
+    chmod -R g-w "$out"
+
+    makeWrapper $out/share/gcm-core/git-credential-manager $out/bin/git-credential-manager \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
+    makeWrapper $out/share/gcm-core/git-credential-manager $out/bin/git-credential-manager-core \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services.";
+    homepage = "https://github.com/git-ecosystem/git-credential-manager";
+    changelog = "https://github.com/git-ecosystem/git-credential-manager/releases/tag/v${version}";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.mit;
+    maintainers = [ maintainers.wrmilling ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bbdb9270d92..90a473bcb7b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2011,6 +2011,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation;
   };
 
+  git-credential-manager = callPackage ../applications/version-management/git-credential-manager { };
+
   git-credential-oauth = callPackage ../applications/version-management/git-credential-oauth { };
 
   git-crypt = callPackage ../applications/version-management/git-crypt { };
