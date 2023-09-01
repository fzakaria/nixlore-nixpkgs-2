From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.pyinstrument: disable on unsupported Python releases
Date: Fri, 01 Sep 2023 10:53:44 +0000
Message-ID: <252751.patch.ad966e79724f@nixpkgs.nixlore.dev>
In-Reply-To: <252751@nixpkgs.nixlore.dev>
References: <252751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252751/commits/ad966e79724f461cfa3b28aa7463525283f2a20d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinstrument/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyinstrument/default.nix b/pkgs/development/python-modules/pyinstrument/default.nix
index ad560fda112c5..ed83f9e138e46 100644
--- a/pkgs/development/python-modules/pyinstrument/default.nix
+++ b/pkgs/development/python-modules/pyinstrument/default.nix
@@ -2,12 +2,15 @@
 , lib
 , buildPythonPackage
 , fetchFromGitHub
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyinstrument";
   version = "4.5.2";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "joerick";
     repo = pname;
