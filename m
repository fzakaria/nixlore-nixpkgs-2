From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] Add XStatic-asciinema-player
Date: Mon, 15 Mar 2021 15:12:18 +0000
Message-ID: <116429.patch.f4cecfacd163@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429/commits/f4cecfacd1632df7bf1a246b06e65f8e38ffc7e3
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../XStatic-asciinema-player/default.nix      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/XStatic-asciinema-player/default.nix

diff --git a/pkgs/development/python-modules/XStatic-asciinema-player/default.nix b/pkgs/development/python-modules/XStatic-asciinema-player/default.nix
new file mode 100644
index 000000000000..ece7814f6304
--- /dev/null
+++ b/pkgs/development/python-modules/XStatic-asciinema-player/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "XStatic-asciinema-player";
+  version = "1.0.0";
+
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "cb11ad0d43deff3a1c3690c74f0c731cff5b862c73339df2edd91133e1496fbc";
+  };
+
+  doCheck = false; # pypi version doesn't include tests
+
+  meta = {
+    description = "asciinema-player packaged for setuptools";
+    longDescription = ''
+      Web player for terminal session recordings (as produced by asciinema recorder)
+      that you can use on your website by simply adding <asciinema-player> tag
+    '';
+    homepage = "https://github.com/asciinema/asciinema-player";
+    license = lib.licenses.apache;
+  };
+}
