From: "jaminW55" <wellerbp@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gazou: init at 0.2.1
Date: Fri, 18 Aug 2023 20:52:12 +0000
Message-ID: <250029.patch.182c112b9b63@nixpkgs.nixlore.dev>
In-Reply-To: <250029@nixpkgs.nixlore.dev>
References: <250029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250029/commits/182c112b9b634a0c811ef02cf410452e79a15d74
X-GitHub-Login: jaminW55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/Gazou/default.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/tools/text/Gazou/default.nix

diff --git a/pkgs/tools/text/Gazou/default.nix b/pkgs/tools/text/Gazou/default.nix
new file mode 100644
index 000000000000..a0c101e9e8d3
--- /dev/null
+++ b/pkgs/tools/text/Gazou/default.nix
@@ -0,0 +1,29 @@
+# gazou.nix
+{ lib, stdenv, fetchFromGitHub, cmake, leptonica, pkgconfig, qtbase, qtx11extras, tesseract, wrapQtAppsHook }:
+
+stdenv.mkDerivation {
+  pname = "gazou";
+  version = "unstable-2023-05-14";
+
+  src = fetchFromGitHub {
+    owner = "kamui-fin";
+    repo = "gazou";
+    rev = "2114963698c94ec7e8f9023f8b6dbfa8437337de";
+    sha256 = "sha256-CiIQNwL+vrCLgmOdPt6OaS0dJfw46lhM9u4hUSlTW5I=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig wrapQtAppsHook ];
+  buildInputs = [ tesseract leptonica qtbase qtx11extras ];
+
+  cmakeArgs = [
+    "-DGUI=ON"
+  ];
+
+  meta = {
+    description = "A OCR for Japanese and Chinese Characters";
+    license = lib.licenses.gpl3Only;
+    homepage = "https://github.com/kamui-fin/gazou";
+    maintainers = with lib.maintainers; [ jaminW55 ];
+  };
+}
