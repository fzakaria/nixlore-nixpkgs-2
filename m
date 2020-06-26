From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] termdown: Add a missing dependency on setuptools
Date: Fri, 26 Jun 2020 07:39:13 +0000
Message-ID: <91553.patch.94ae3f10f352@nixpkgs.nixlore.dev>
In-Reply-To: <91553@nixpkgs.nixlore.dev>
References: <91553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91553/commits/94ae3f10f352cafeb961da11a6dbc99e1b4bf6ec
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/termdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
index 94eacb1fe067..a0c74774a8ca 100644
--- a/pkgs/applications/misc/termdown/default.nix
+++ b/pkgs/applications/misc/termdown/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, buildPythonApplication,
-click, pyfiglet, dateutil}:
+click, pyfiglet, dateutil, setuptools}:
 
 with stdenv.lib;
 
@@ -15,7 +15,7 @@ buildPythonApplication rec {
     owner  = "trehn";
   };
 
-  propagatedBuildInputs = [ dateutil click pyfiglet ];
+  propagatedBuildInputs = [ dateutil click pyfiglet setuptools ];
 
   meta = with stdenv.lib; {
     description     = "Starts a countdown to or from TIMESPEC";
