From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woeusb-ng: Init at v0.2.8
Date: Tue, 17 Aug 2021 08:19:29 +0000
Message-ID: <134407.patch.dcddbb959a2d@nixpkgs.nixlore.dev>
In-Reply-To: <134407@nixpkgs.nixlore.dev>
References: <134407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134407/commits/dcddbb959a2da229c250150bfed22b59a09fe863
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/misc/woeusb-ng/default.nix | 29 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/woeusb-ng/default.nix

diff --git a/pkgs/tools/misc/woeusb-ng/default.nix b/pkgs/tools/misc/woeusb-ng/default.nix
new file mode 100644
index 000000000000..a79e447fec5e
--- /dev/null
+++ b/pkgs/tools/misc/woeusb-ng/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchurl, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "woeusb-ng";
+  version = "0.2.8";
+
+  doCheck = false;
+
+  src = fetchurl {
+    url = "https://github.com/WoeUSB/WoeUSB-ng/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "8a7e0bd6ced96a02d7a3ad829073809a67d20e6099104ce0a9f5234699a07666";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    wxPython_4_1
+    termcolor
+    pillow
+    six
+    numpy
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/WoeUSB/WoeUSB-ng";
+    description = "A Linux program to create a Windows USB stick installer from a real Windows DVD or image.";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ felixsinger ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b3823351c4a..75e4bbc9cc61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10230,6 +10230,8 @@ with pkgs;
 
   woeusb = callPackage ../tools/misc/woeusb { };
 
+  woeusb-ng = callPackage ../tools/misc/woeusb-ng { };
+
   wslu = callPackage ../tools/system/wslu { };
 
   chase = callPackage ../tools/system/chase { };
