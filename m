From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.mitmproxy: disable for Python < 3.8
Date: Sun, 21 Feb 2021 21:39:12 +0000
Message-ID: <113948.patch.b5217c5d2a14@nixpkgs.nixlore.dev>
In-Reply-To: <113948@nixpkgs.nixlore.dev>
References: <113948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113948/commits/b5217c5d2a1425d1ff1304047856a60416b1a1d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 28eea2f430b8..6dfac8224053 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -44,7 +44,7 @@
 buildPythonPackage rec {
   pname = "mitmproxy";
   version = "6.0.2";
-  disabled = isPy27;
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner  = pname;
