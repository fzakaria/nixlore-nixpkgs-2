From: "Rohan Ferris" <r.ferris@library.uq.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mouse-m908 3.3
Date: Tue, 25 Oct 2022 04:31:03 +0000
Message-ID: <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
In-Reply-To: <197661@nixpkgs.nixlore.dev>
References: <197661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197661/commits/1c0c971b25eac59e87f4533897959f50dffc93a0
X-GitHub-Login: rferris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mouse-m908/default.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/tools/misc/mouse-m908/default.nix

diff --git a/pkgs/tools/misc/mouse-m908/default.nix b/pkgs/tools/misc/mouse-m908/default.nix
new file mode 100644
index 000000000000..651864567c1d
--- /dev/null
+++ b/pkgs/tools/misc/mouse-m908/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, libusb1, cmake, udev, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "mouse-m908";
+  version = "3.3";
+  tag = "v${version}";
+
+  src = fetchFromGitHub {
+    owner = "dokutan";
+    repo = "mouse_m908";
+    rev = tag;
+    sha256 = "sha256-jat5K7P3Z5R1L5jI4pilNFU7q0xtRxwd4oXMYRW0mUU=";
+  };
+
+  nativeBuildInputs = [ pkg-config cmake ];
+  buildInputs = [ libusb1 ];
+
+  meta = with lib; {
+    description = "An application to configure Redragon mice.";
+    homepage = "https://github.com/dokutan/mouse_m908";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ rferris ];
+    platforms = platforms.linux;
+  };
+}
