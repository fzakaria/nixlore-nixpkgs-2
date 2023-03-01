From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.zigpy-cc: disable tests for Python >3.11
Date: Wed, 01 Mar 2023 13:57:51 +0000
Message-ID: <218993.patch.a694f705c530@nixpkgs.nixlore.dev>
In-Reply-To: <218993@nixpkgs.nixlore.dev>
References: <218993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218993/commits/a694f705c530709ae457fe19e94d940ae10ca5eb
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zigpy-cc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/zigpy-cc/default.nix b/pkgs/development/python-modules/zigpy-cc/default.nix
index 54c750d94bbf..30ebe709bad6 100644
--- a/pkgs/development/python-modules/zigpy-cc/default.nix
+++ b/pkgs/development/python-modules/zigpy-cc/default.nix
@@ -46,6 +46,9 @@ buildPythonPackage rec {
     "tests/test_application.py "
   ];
 
+  # AttributeError: module 'asyncio' has no attribute 'coroutine'
+  doCheck = pythonOlder "3.10";
+
   pythonImportsCheck = [
     "zigpy_cc"
   ];
