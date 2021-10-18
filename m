From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.teslajsonpy: 1.1.0 -> 1.1.1
Date: Mon, 18 Oct 2021 06:27:44 +0000
Message-ID: <142052.patch.b091b3b853ec@nixpkgs.nixlore.dev>
In-Reply-To: <142052@nixpkgs.nixlore.dev>
References: <142052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142052/commits/b091b3b853ec9ecb536a1d96e7d057e3b112b15d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/teslajsonpy/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/teslajsonpy/default.nix b/pkgs/development/python-modules/teslajsonpy/default.nix
index ba90946a9744..2af8fb5f5b6a 100644
--- a/pkgs/development/python-modules/teslajsonpy/default.nix
+++ b/pkgs/development/python-modules/teslajsonpy/default.nix
@@ -10,19 +10,22 @@
 , poetry-core
 , pytest-asyncio
 , pytestCheckHook
+, pythonOlder
 , wrapt
 }:
 
 buildPythonPackage rec {
   pname = "teslajsonpy";
-  version = "1.1.0";
+  version = "1.1.1";
   format = "pyproject";
 
+  disabled = pythonOlder "3.6";
+
   src = fetchFromGitHub {
     owner = "zabuldon";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1f6gbv6pczr5nhk8jmqpskvlffjd4ai4bkrmcj171mwq45vig6xr";
+    sha256 = "sha256-FuWDNSCyk+nirIwy+hI3y3WMYoRbOrvpLhPx8Arrrv4=";
   };
 
   nativeBuildInputs = [
