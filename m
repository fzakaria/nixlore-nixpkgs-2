From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] termdown: Add a simple test
Date: Fri, 26 Jun 2020 07:39:14 +0000
Message-ID: <91553.patch.33544680856f@nixpkgs.nixlore.dev>
In-Reply-To: <91553@nixpkgs.nixlore.dev>
References: <91553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91553/commits/33544680856ff265598612c018344d4ece7bb290
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ensures that the program starts correctly with sensible parameters
---
 pkgs/applications/misc/termdown/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/termdown/default.nix b/pkgs/applications/misc/termdown/default.nix
index a0c74774a8ca..4670f2fd6c76 100644
--- a/pkgs/applications/misc/termdown/default.nix
+++ b/pkgs/applications/misc/termdown/default.nix
@@ -17,6 +17,10 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [ dateutil click pyfiglet setuptools ];
 
+  checkPhase = ''
+    ${placeholder "out"}/bin/termdown --no-figlet 1
+  '';
+
   meta = with stdenv.lib; {
     description     = "Starts a countdown to or from TIMESPEC";
     longDescription = "Countdown timer and stopwatch in your terminal";
