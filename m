From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pycontrol4: 0.3.1 -> 1.1.0
Date: Sat, 18 Feb 2023 16:32:28 +0000
Message-ID: <216980.patch.ddc5bb43a498@nixpkgs.nixlore.dev>
In-Reply-To: <216980@nixpkgs.nixlore.dev>
References: <216980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216980/commits/ddc5bb43a49805003b8163512ed120aa1ac0afe4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lawtancool/pyControl4/compare/v0.3.1...v1.1.0
---
 .../python-modules/pycontrol4/default.nix         | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycontrol4/default.nix b/pkgs/development/python-modules/pycontrol4/default.nix
index b960b4b7da6d..5719e7640631 100644
--- a/pkgs/development/python-modules/pycontrol4/default.nix
+++ b/pkgs/development/python-modules/pycontrol4/default.nix
@@ -4,24 +4,35 @@
 , fetchFromGitHub
 , aiohttp
 , xmltodict
+, python-socketio
+, websocket-client
 }:
 
 buildPythonPackage rec {
   pname = "pycontrol4";
-  version = "0.3.1";
+  version = "1.1.0";
 
   disabled = pythonOlder "3.6";
 
+  format = "setuptools";
+
   src = fetchFromGitHub {
     owner = "lawtancool";
     repo = "pyControl4";
     rev = "v${version}";
-    sha256 = "068iiyi17ndv6cv124r5dzvififblbi2zw7jgnzb5xi0q093czkj";
+    hash = "sha256-dMv2b6dbMauPvPf4LHKmLF4jnXYRYe6A+2lDtiZDUhY=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "python-socketio>=4,<5" "python-socketio>=4"
+  '';
+
   propagatedBuildInputs = [
     aiohttp
     xmltodict
+    python-socketio
+    websocket-client
   ];
 
   # tests access network
