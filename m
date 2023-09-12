From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quiet: init at 2.3.2
Date: Tue, 12 Sep 2023 23:28:54 +0000
Message-ID: <254839.patch.923e00d5df2d@nixpkgs.nixlore.dev>
In-Reply-To: <254839@nixpkgs.nixlore.dev>
References: <254839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254839/commits/923e00d5df2d7826ca7e352cf1273732c6698705
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quiet/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/qu/quiet/package.nix

diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
new file mode 100644
index 000000000000..af41cd06b73d
--- /dev/null
+++ b/pkgs/by-name/qu/quiet/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  appimageTools,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "quiet";
+  version = "2.3.2";
+
+  src = fetchurl {
+    url = "https://github.com/TryQuiet/quiet/releases/download/@quiet/desktop@${version}/Quiet-${version}.AppImage";
+    hash = "sha256-ByCreCltJzyQGy4M+l69xVE4H74nkjRYZLZ5aL7Hb7g=";
+  };
+
+  meta = {
+    description = "Private, p2p alternative to Slack and Discord built on Tor & IPFS";
+    homepage = "https://github.com/TryQuiet/quiet";
+    changelog = "https://github.com/TryQuiet/quiet/releases/tag/@quiet/desktop@${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kashw2 ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
