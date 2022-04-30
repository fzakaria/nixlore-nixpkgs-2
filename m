From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfel: init at 1.3.2
Date: Sat, 30 Apr 2022 01:40:10 +0000
Message-ID: <170976.patch.a1f1c99444b5@nixpkgs.nixlore.dev>
In-Reply-To: <170976@nixpkgs.nixlore.dev>
References: <170976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170976/commits/a1f1c99444b5ccb9b70dbb8e979a2c055d41aa19
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/xf/xfel/package.nix | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/xf/xfel/package.nix

diff --git a/pkgs/by-name/xf/xfel/package.nix b/pkgs/by-name/xf/xfel/package.nix
new file mode 100644
index 000000000000..bd18d0ffcb5f
--- /dev/null
+++ b/pkgs/by-name/xf/xfel/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  libusb1,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xfel";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "xboot";
+    repo = "xfel";
+    tag = "v${version}";
+    hash = "sha256-fmf+jqCWC7RaLknr/TyRV6VQz4+fp83ynHNk2ACkyfQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libusb1 ];
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX=/"
+  ];
+
+  meta = {
+    description = "Tooling for working with the FEL mode on Allwinner SoCs";
+    homepage = "https://github.com/xboot/xfel";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felixsinger ];
+    platforms = lib.platforms.linux;
+  };
+}
