From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python310Packages.icnsutil: : clean-up meta
Date: Fri, 12 May 2023 06:14:51 +0000
Message-ID: <231417.patch.277b020a895a@nixpkgs.nixlore.dev>
In-Reply-To: <231417@nixpkgs.nixlore.dev>
References: <231417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231417/commits/277b020a895ab5f0f3e17fb241e34e421f137788
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 pkgs/development/python-modules/icnsutil/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/icnsutil/default.nix b/pkgs/development/python-modules/icnsutil/default.nix
index 087aeafbd083..2365bab42e65 100644
--- a/pkgs/development/python-modules/icnsutil/default.nix
+++ b/pkgs/development/python-modules/icnsutil/default.nix
@@ -22,10 +22,11 @@ buildPythonPackage rec {
     ${python.interpreter} tests/test_cli.py
   '';
 
-  meta = {
+  meta = with lib; {
+    description = "Create and extract .icns files";
     homepage = "https://github.com/relikd/icnsutil";
-    description = "Create and extract .icns files.";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.reckenrode ];
+    changelog = "https://github.com/relikd/icnsutil/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ reckenrode ];
   };
 }
