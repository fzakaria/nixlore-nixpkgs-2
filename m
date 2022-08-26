From: "Daniel Fitzpatrick" <crinklywrappr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tdfgo: init at git commit 9f0b3325eed3
Date: Fri, 26 Aug 2022 04:14:38 +0000
Message-ID: <188351.patch.dad942b23afd@nixpkgs.nixlore.dev>
In-Reply-To: <188351@nixpkgs.nixlore.dev>
References: <188351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188351/commits/dad942b23afda99e591464a6e56a4b278fc2fe07
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tdfgo/default.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/tools/misc/tdfgo/default.nix

diff --git a/pkgs/tools/misc/tdfgo/default.nix b/pkgs/tools/misc/tdfgo/default.nix
new file mode 100644
index 000000000000..1c16e3f77b35
--- /dev/null
+++ b/pkgs/tools/misc/tdfgo/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildGo118Module, fetchFromGitHub }:
+
+buildGo118Module rec {
+  pname = "tdfgo";
+  version = "v0.0.0-9f0b3315eed32409639a05aca55d7a0252681193";
+  src = fetchFromGitHub {
+    owner = "digitallyserviced";
+    repo = "tdfgo";
+    rev = "9f0b3315eed32409639a05aca55d7a0252681193";
+    sha256 = "sha256-Lr4+bXdVxYbCXKVzE+fjeLD559HuABK6lOLJ0sBBGNY=";
+  };
+  vendorSha256 = "sha256-T6PSs5NfXSXvzlq67rIDbzURyA+25df3nMMfufo0fow=";
+
+  meta = with lib; {
+    description = "TheDraw font parser and console text renderer.";
+    longDescription = "Supports more fonts than `tdfiglet`, and packs more features.";
+    homepage = "https://github.com/digitallyserviced/tdfgo";
+    license = licenses.cc0;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [crinklywrappr];
+  };
+}
