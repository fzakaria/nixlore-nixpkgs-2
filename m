From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/46] pythonPackages.liquidctl: Disable checkPhase properly
Date: Mon, 04 Jan 2021 09:53:14 +0000
Message-ID: <108378.patch.0165a72e092d@nixpkgs.nixlore.dev>
In-Reply-To: <108378@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378/commits/0165a72e092d150c6cbf4706796d4d8ee6b346d3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/liquidctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/liquidctl/default.nix b/pkgs/development/python-modules/liquidctl/default.nix
index 5311c581317b..97d80fbbbda7 100644
--- a/pkgs/development/python-modules/liquidctl/default.nix
+++ b/pkgs/development/python-modules/liquidctl/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   ];
 
   # does not contain tests
-  disableCheck = false;
+  doCheck = false;
   pythonImportsCheck = [ "liquidctl" ];
 
   meta = with lib; {
