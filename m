From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] isso: fix check phase
Date: Mon, 14 Feb 2022 23:34:18 +0000
Message-ID: <160067.patch.83c88278c3c8@nixpkgs.nixlore.dev>
In-Reply-To: <160067@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067/commits/83c88278c3c845d7183c3280ce975a6d36f375eb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/isso/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
index f02fc8df3b1b..4368663ef796 100644
--- a/pkgs/servers/isso/default.nix
+++ b/pkgs/servers/isso/default.nix
@@ -50,7 +50,9 @@ with python3Packages; buildPythonApplication rec {
   checkInputs = [ nose ];
 
   checkPhase = ''
-    ${python.interpreter} setup.py nosetests
+    runHook preCheck
+    ${python.interpreter} -m nose
+    runHook postCheck
   '';
 
   passthru.tests = { inherit (nixosTests) isso; };
