From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.coapthon3: disabled for Python 2.7
Date: Thu, 26 Nov 2020 21:05:56 +0000
Message-ID: <105078.patch.b4c38bc84197@nixpkgs.nixlore.dev>
In-Reply-To: <105078@nixpkgs.nixlore.dev>
References: <105078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105078/commits/b4c38bc841976f47d744b965d2acbc240abc353f
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coapthon3/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/coapthon3/default.nix b/pkgs/development/python-modules/coapthon3/default.nix
index 1e519f074c2c..6f22e8e9f296 100644
--- a/pkgs/development/python-modules/coapthon3/default.nix
+++ b/pkgs/development/python-modules/coapthon3/default.nix
@@ -1,8 +1,9 @@
-{ buildPythonPackage, cachetools, fetchFromGitHub, lib }:
+{ buildPythonPackage, cachetools, fetchFromGitHub, isPy27, lib }:
 
 buildPythonPackage rec {
   pname = "CoAPthon3";
   version = "1.0.1";
+  disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "Tanganelli";
