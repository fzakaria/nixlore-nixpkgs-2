From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python3Packages.pixel-ring: init at 0.1.0
Date: Thu, 24 Feb 2022 00:29:37 +0000
Message-ID: <161596.patch.d63a79d565dc@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/d63a79d565dcfa1a50e968639b38ac9cad109d2b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pixel-ring/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pixel-ring/default.nix

diff --git a/pkgs/development/python-modules/pixel-ring/default.nix b/pkgs/development/python-modules/pixel-ring/default.nix
new file mode 100644
index 000000000000..2e491aaefa37
--- /dev/null
+++ b/pkgs/development/python-modules/pixel-ring/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# runtime
+, pyusb
+, spidev
+}:
+
+let
+  version = "0.1.0";
+in
+buildPythonPackage {
+  pname = "pixel-ring";
+  inherit version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "respeaker";
+    repo = "pixel_ring";
+    rev = version;
+    hash = "sha256-J9kScjD6Xon0YWGxFU881bIbjmDpY7cnWzJ8G0SOKaw=";
+  };
+
+  propagatedBuildInputs = [
+    pyusb
+    spidev
+  ];
+
+  # no tests
+  doCheck = false;
+
+  # tries to communicate with SPI device on import
+  pythonImportsCheck = [
+  ];
+
+  meta = with lib; {
+    description = "RGB LED library for Respeaker Mic Arrays";
+    longDescription = ''
+       RGB LED library for ReSpeaker 4 Mic Array, ReSpeaker V2 & ReSpeaker USB 6+1 Mic Array.
+    '';
+    homepage = "https://github.com/respeaker/pixel_ring";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f5826b8cfa4..e5051beee803 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6278,6 +6278,8 @@ in {
     inherit (pkgs.libsForQt5) soqt;
   };
 
+  pixel-ring = callPackage ../development/python-modules/pixel-ring { };
+
   pixelmatch = callPackage ../development/python-modules/pixelmatch { };
 
   pkce = callPackage ../development/python-modules/pkce { };
