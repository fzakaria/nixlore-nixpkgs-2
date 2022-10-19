From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.aioswitcher: disable on older Python releases
Date: Wed, 19 Oct 2022 12:06:25 +0000
Message-ID: <196750.patch.83728a5c43b4@nixpkgs.nixlore.dev>
In-Reply-To: <196750@nixpkgs.nixlore.dev>
References: <196750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196750/commits/83728a5c43b430ac8e733c25ad8abe37003e4502
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioswitcher/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 0997786ba8ba..2b6b7fede1d8 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -8,6 +8,7 @@
 , pytest-resource-path
 , pytest-sugar
 , pytestCheckHook
+, pythonOlder
 , time-machine
 }:
 
@@ -16,6 +17,8 @@ buildPythonPackage rec {
   version = "3.1.0";
   format = "pyproject";
 
+  disabled = pythonOlder "3.9";
+
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = pname;
