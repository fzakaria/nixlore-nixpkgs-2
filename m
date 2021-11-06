From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sat, 06 Nov 2021 23:21:27 +0000
Message-ID: <144949.patch.801d9162a29f@nixpkgs.nixlore.dev>
In-Reply-To: <144949@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949/commits/801d9162a29ffc1fa15f9d58f602e3ad4c841233
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/pinta/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
index 510c3d1e9bba..66804fc3110b 100644
--- a/pkgs/applications/graphics/pinta/default.nix
+++ b/pkgs/applications/graphics/pinta/default.nix
@@ -41,10 +41,10 @@ buildDotnetPackage rec {
       "Mono\\.Addins\\.Setup"
     ];
 
-    stripVersion = version: file:
+    stripVersion = name: file:
       let
-        match = ''<Reference Include="pinta-${version}([ ,][^"]*)?"'';
-        replace = ''<Reference Include="pinta-${version}"'';
+        match = ''<Reference Include="${name}([ ,][^"]*)?"'';
+        replace = ''<Reference Include="${name}"'';
       in
       "sed -i -re 's/${match}/${replace}/g' ${file}\n";
 
