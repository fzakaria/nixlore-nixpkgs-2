From: "Quag" <quaggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zutty: init at 0.14
Date: Sun, 24 Sep 2023 23:27:35 +0000
Message-ID: <257156.patch.a2a68253ef04@nixpkgs.nixlore.dev>
In-Reply-To: <257156@nixpkgs.nixlore.dev>
References: <257156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257156/commits/a2a68253ef0488e44e5550ad9c815a9bec3954fe
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zutty/package.nix | 47 +++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/zu/zutty/package.nix

diff --git a/pkgs/by-name/zu/zutty/package.nix b/pkgs/by-name/zu/zutty/package.nix
new file mode 100644
index 000000000000..96d94c6521b9
--- /dev/null
+++ b/pkgs/by-name/zu/zutty/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, freetype
+, wafHook
+, python3
+, libXmu
+, glew-egl
+, ucs-fonts
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zutty";
+  version = "0.14";
+
+  src = fetchFromGitHub {
+    owner = "tomscii";
+    repo = "zutty";
+    rev = finalAttrs.version;
+    hash = "sha256-b/q7hIi/U/GkKo+MIFX2wWnHZAy5rQGXNul3I1pxo1Q=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/options.h \
+      --replace /usr/share/fonts ${ucs-fonts}/share/fonts
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    wafHook
+    python3
+  ];
+
+  buildInputs = [
+    freetype
+    libXmu
+    glew-egl
+  ];
+
+  meta = {
+    homepage = "https://tomscii.sig7.se/zutty/";
+    description = "X terminal emulator rendering through OpenGL ES Compute Shaders";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.quag ];
+    platforms = lib.platforms.linux;
+  };
+})
