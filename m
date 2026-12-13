From: "Nile Jocson" <atraphaxiae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sacd-extract: init at 0.3.9.3
Date: Sun, 13 Dec 2026 10:53:17 +0000
Message-ID: <601796.patch.07b4c3eb35d5@nixpkgs.nixlore.dev>
In-Reply-To: <601796@nixpkgs.nixlore.dev>
References: <601796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601796/commits/07b4c3eb35d571c0b145cc980c0ed0acb311bb28
X-GitHub-Login: atraphaxiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sacd-extract/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/sa/sacd-extract/package.nix

diff --git a/pkgs/by-name/sa/sacd-extract/package.nix b/pkgs/by-name/sa/sacd-extract/package.nix
new file mode 100644
index 000000000000..06b75f902528
--- /dev/null
+++ b/pkgs/by-name/sa/sacd-extract/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libxml2
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sacd-extract";
+  version = "0.3.9.3";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sacd-ripper";
+    repo = "sacd-ripper";
+    tag = finalAttrs.version;
+    hash = "sha256-2nHeXcUXr+YHRmu9L+OA3eqZthUCas+VDLswUCXsxbg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ libxml2 ];
+
+  sourceRoot = "${finalAttrs.src.name}/tools/sacd_extract";
+  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.5)"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 sacd_extract -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Extract DSD files from an SACD image";
+    homepage = "https://sacd-ripper.github.io/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ atraphaxiae ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "sacd_extract";
+  };
+})
