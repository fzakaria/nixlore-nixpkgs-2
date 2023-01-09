From: "r17x" <ri7nz@evilfactory.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xbar: init at 2.1.7-beta
Date: Mon, 09 Jan 2023 01:20:41 +0000
Message-ID: <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
In-Reply-To: <209794@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794/commits/c304abf7cf0e60b8af36777a279e2f474a7da896
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbar/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/xb/xbar/package.nix

diff --git a/pkgs/by-name/xb/xbar/package.nix b/pkgs/by-name/xb/xbar/package.nix
new file mode 100644
index 000000000000..72cae27c5b8d
--- /dev/null
+++ b/pkgs/by-name/xb/xbar/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xbar";
+  version = "2.1.7-beta";
+
+  src = fetchurl {
+    url = "https://github.com/matryer/xbar/releases/download/v${finalAttrs.version}/xbar.v${finalAttrs.version}.dmg";
+    sha256 = "sha256-Cn6nxA5NTi7M4NrjycN3PUWd31r4Z0T3DES5+ZAbxz8=";
+  };
+
+  sourceRoot = "xbar.app";
+
+  nativeBuildInputs = [ undmg ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/xbar.app
+    cp -R . $out/Applications/xbar.app
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Put the output from any script or program into your macOS Menu Bar (the BitBar reboot)";
+    homepage = "https://xbarapp.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ r17x ];
+    license = lib.licenses.mit;
+  };
+})
