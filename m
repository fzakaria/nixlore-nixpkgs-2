From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.captcha: init at 0.4
Date: Thu, 19 Jan 2023 05:57:15 +0000
Message-ID: <211528.patch.d2c183b2d75f@nixpkgs.nixlore.dev>
In-Reply-To: <211528@nixpkgs.nixlore.dev>
References: <211528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211528/commits/d2c183b2d75fd058400be794fe8c9890ea1c29df
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/captcha/default.nix        | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/captcha/default.nix

diff --git a/pkgs/development/python-modules/captcha/default.nix b/pkgs/development/python-modules/captcha/default.nix
new file mode 100644
index 000000000000..db7841b91557
--- /dev/null
+++ b/pkgs/development/python-modules/captcha/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, pillow
+, nose
+}:
+
+buildPythonPackage rec {
+  pname = "captcha";
+  version = "0.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-KuXo2qxPFkm1ezQyi8xFumkbXHB/xvvdAW4hOuzpqLg=";
+  };
+
+  checkInputs = [ nose ];
+  propagatedBuildInputs = [ setuptools pillow ];
+
+  meta = with lib; {
+    description = "A captcha library that generates audio and image CAPTCHAs.";
+    homepage = "https://github.com/lepture/captcha";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ MrMebelMan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dc3b5b1ddf13..be660a27e37e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1547,6 +1547,8 @@ self: super: with self; {
     inherit (pkgs) capstone;
   };
 
+  captcha = callPackage ../development/python-modules/captcha { };
+
   capturer = callPackage ../development/python-modules/capturer { };
 
   carbon = callPackage ../development/python-modules/carbon { };
