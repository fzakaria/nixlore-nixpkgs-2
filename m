From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kindletool: init at 1.6.5
Date: Tue, 26 Sep 2023 06:27:27 +0000
Message-ID: <257403.patch.e935a415da08@nixpkgs.nixlore.dev>
In-Reply-To: <257403@nixpkgs.nixlore.dev>
References: <257403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257403/commits/e935a415da08789b06fe646eb89d17160821f09c
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kindletool/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ki/kindletool/package.nix

diff --git a/pkgs/by-name/ki/kindletool/package.nix b/pkgs/by-name/ki/kindletool/package.nix
new file mode 100644
index 000000000000..20e5a53812a7
--- /dev/null
+++ b/pkgs/by-name/ki/kindletool/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, libarchive
+, zlib
+, nettle
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "KindleTool";
+  version = "1.6.5";
+
+  src = fetchFromGitHub {
+    owner = "NiLuJe";
+    repo = "KindleTool";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Io+tfwgRAPEx+TQKZLBGrrHGAVS6ndgOOh+KlBh4t2U=";
+  };
+
+  patchPhase = ''
+    substituteInPlace KindleTool/Makefile \
+      --replace "DESTDIR?=/usr/local" "DESTDIR?=$out"
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zlib libarchive nettle ];
+
+  meta = with lib; {
+    description = "A tool for creating & extracting Kindle updates and more";
+    homepage = "https://github.com/NiLuJe/KindleTool";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ocfox ];
+    mainProgram = "KindleTool";
+    platforms = platforms.all;
+  };
+})
