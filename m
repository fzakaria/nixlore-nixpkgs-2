From: "Mohamed A. Elmeligy" <mohamedayman.fcis@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] add xfce-polkit
Date: Tue, 27 Jun 2023 12:17:05 +0000
Message-ID: <240110.patch.62a1420e5429@nixpkgs.nixlore.dev>
In-Reply-To: <240110@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110/commits/62a1420e542945ca23c0dad1ff9426d2eb6a7cad
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xfce/core/xfce-polkit/default.nix         | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/desktops/xfce/core/xfce-polkit/default.nix

diff --git a/pkgs/desktops/xfce/core/xfce-polkit/default.nix b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
new file mode 100644
index 000000000000..7bc7a8ac619c
--- /dev/null
+++ b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, gtk3
+, glib
+, libxfce4ui
+, polkit
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xfce-polkit";
+  version = "0.3";
+
+  src = fetchurl {
+    url = "https://github.com/ncopa/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
+    sha256 = "sha256-Vk5WaoPC3V/CGZSB3rVoQnl/776YXU5VIZusvrVz8jo=";
+  };
+
+  nativeBuildInputs = [
+    glib
+    pkg-config
+  ];
+
+  buildInputs = [
+    libxfce4ui
+    gtk3
+    polkit
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "A simple PolicyKit authentication agent for XFCE";
+    homepage = "https://github.com/ncopa/xfce-polkit";
+    license = [ licenses.gpl2Plus ];
+    platforms = platforms.unix;
+    maintainers = teams.xfce.members;
+  };
+}
