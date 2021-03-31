From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylitterbot: 2021.2.5 -> 2021.3.1
Date: Wed, 31 Mar 2021 23:34:41 +0000
Message-ID: <118183.patch.f32ec5a93318@nixpkgs.nixlore.dev>
In-Reply-To: <118183@nixpkgs.nixlore.dev>
References: <118183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118183/commits/f32ec5a933183cbffed143879f66b6117662e637
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylitterbot/default.nix        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index f15cbc80a6df..7aa5bebfaa0a 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -3,28 +3,35 @@
 , buildPythonPackage
 , fetchFromGitHub
 , httpx
+, pytest-asyncio
+, pytestCheckHook
 , pythonOlder
+, pytz
 }:
 
 buildPythonPackage rec {
   pname = "pylitterbot";
-  version = "2021.2.5";
+  version = "2021.3.1";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "natekspencer";
     repo = pname;
     rev = version;
-    sha256 = "0705bxm0rlpgwg8my7z5pp6y362bs2j53zy1yslha0ya6cgx37g8";
+    sha256 = "sha256-w2iyzCYoma8zQsXGIQnpgijDHNqmlvCnbeyF7PmLz9c=";
   };
 
   propagatedBuildInputs = [
     authlib
     httpx
+    pytz
+  ];
+
+  checkInputs = [
+    pytest-asyncio
+    pytestCheckHook
   ];
 
-  # Project has no tests
-  doCheck = false;
   pythonImportsCheck = [ "pylitterbot" ];
 
   meta = with lib; {
