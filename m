From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.qualysclient: fix invalid specifier
Date: Sun, 23 Apr 2023 10:42:37 +0000
Message-ID: <227771.patch.58f2928ed51b@nixpkgs.nixlore.dev>
In-Reply-To: <227771@nixpkgs.nixlore.dev>
References: <227771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227771/commits/58f2928ed51bd2a0de5fc19c188fdd5b1ef57b0a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qualysclient/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/qualysclient/default.nix b/pkgs/development/python-modules/qualysclient/default.nix
index d53c9e80a6c6..be16a8c48cc5 100644
--- a/pkgs/development/python-modules/qualysclient/default.nix
+++ b/pkgs/development/python-modules/qualysclient/default.nix
@@ -27,6 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-+SZICysgSC4XeXC9CCl6Yxb47V9c1eMp7KcpH8J7kK0=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "version=__version__," 'version="${version}",'
+  '';
+
   propagatedBuildInputs = [
     certifi
     charset-normalizer
