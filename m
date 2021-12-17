From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] writers.makePythonWriter: drop flake8 checks for Python 2 scripts
Date: Fri, 17 Dec 2021 17:03:03 +0000
Message-ID: <151103.patch.47862786b25b@nixpkgs.nixlore.dev>
In-Reply-To: <151103@nixpkgs.nixlore.dev>
References: <151103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151103/commits/47862786b25be878bde370afe8244b6996175e81
X-GitHub-Login: tapayne88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10c725dc6bc28859870fd7c54d0d6399fcaecd7c)
---
 pkgs/build-support/writers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index 4b4d4bb203e0..3797df56afa5 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -240,9 +240,9 @@ rec {
       then "${python}/bin/python"
       else "${python.withPackages (ps: libraries)}/bin/python"
     ;
-    check = writeDash "python2check.sh" ''
+    check = optionalString python.isPy3k (writeDash "pythoncheck.sh" ''
       exec ${pythonPackages.flake8}/bin/flake8 --show-source ${ignoreAttribute} "$1"
-    '';
+    '');
   } name;
 
   # writePython2 takes a name an attributeset with libraries and some python2 sourcecode and
