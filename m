From: "mib" <mib@mib.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swhkd: init at 1.2.2
Date: Fri, 15 Sep 2023 22:09:06 +0000
Message-ID: <255374.patch.03cccb60c220@nixpkgs.nixlore.dev>
In-Reply-To: <255374@nixpkgs.nixlore.dev>
References: <255374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255374/commits/03cccb60c220ba25a0aa7be7221204156fe29bc6
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swhkd/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sw/swhkd/package.nix

diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
new file mode 100644
index 000000000000..e3aa86ab5139
--- /dev/null
+++ b/pkgs/by-name/sw/swhkd/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "swhkd";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "waycrate";
+    repo  = "swhkd";
+    rev = version;
+    hash = "sha256-mpE+//a44wwraCCpBTnWXslLROF2dSIcv/kdpxHLD4M=";
+  };
+
+  cargoHash = "sha256-H14YwK4Ow86UxVXoclCjk2xYtu8L/44zkzf9gpveAh8=";
+
+  meta = with lib; {
+    description = "Display protocol-independent hotkey daemon";
+    longDescription = ''
+      A display protocol-independent hotkey daemon made in Rust.
+      Uses an easy-to-use configuration system inspired by sxhkd, so you can easily add or remove hotkeys.
+      Attempts to be a drop-in replacement of sxhkd, meaning your sxhkd config file should be compatible with swhkd.
+    '';
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ mib ];
+    platforms = platforms.linux;
+  };
+}
