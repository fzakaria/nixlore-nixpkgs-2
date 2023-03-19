From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.httpx-socks: relax httpcore dependency, remove unused inputs
Date: Sun, 19 Mar 2023 21:31:33 +0000
Message-ID: <222088.patch.60d7c072ab5a@nixpkgs.nixlore.dev>
In-Reply-To: <222088@nixpkgs.nixlore.dev>
References: <222088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222088/commits/60d7c072ab5ac38643315d4b13119ce437661dd6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-socks/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index 3ac4635ab71f..32d0f0081f44 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -1,7 +1,6 @@
 { lib
 , async-timeout
 , buildPythonPackage
-, curio
 , fetchFromGitHub
 , flask
 , httpcore
@@ -12,7 +11,6 @@
 , pytestCheckHook
 , python-socks
 , pythonOlder
-, sniffio
 , starlette
 , trio
 , yarl
@@ -32,6 +30,11 @@ buildPythonPackage rec {
     hash = "sha256-HwLJ2pScgiNmM/l14aKp47MMuGW1qSaIq7ujpCSRtqA=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "'httpcore>=0.14.0,<0.17.0'," "'httpcore>=0.14.0,<0.18.0',"
+  '';
+
   propagatedBuildInputs = [
     httpx
     httpcore
