From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.mitmproxy: disable for Python < 3.8
Date: Wed, 20 Jan 2021 06:06:19 +0000
Message-ID: <110091.patch.581ab1a2c918@nixpkgs.nixlore.dev>
In-Reply-To: <110091@nixpkgs.nixlore.dev>
References: <110091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110091/commits/581ab1a2c918bfd7ac94e9d3a7bb6c6042850532
X-GitHub-Login: r-ryantm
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
