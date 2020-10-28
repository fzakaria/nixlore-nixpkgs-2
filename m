From: "tarnacious" <tarn@tarnbarford.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated Freecad fixes AddonManager bug
Date: Wed, 28 Oct 2020 10:30:41 +0000
Message-ID: <101915.patch.84b829719da2@nixpkgs.nixlore.dev>
In-Reply-To: <101915@nixpkgs.nixlore.dev>
References: <101915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101915/commits/84b829719da2686d24ac647fae8abfd91d4a126f
X-GitHub-Login: tarnacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this bug the prevents the AddonManager working on the 20.03
and on master I think. Updating freecad-unstable to a newer version that
include this commit fixes the issue for me.

https://github.com/FreeCAD/FreeCAD/commit/72eb41b24f12b572d55081042160954b93f4614c
---
 pkgs/applications/graphics/freecad/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
index 3a5d36dfac19..d4da5c420afe 100644
--- a/pkgs/applications/graphics/freecad/default.nix
+++ b/pkgs/applications/graphics/freecad/default.nix
@@ -9,13 +9,13 @@ let
   pythonPackages = python3Packages;
 in mkDerivation rec {
   pname = "freecad-unstable";
-  version = "2020-10-17";
+  version = "2020-10-28";
 
   src = fetchFromGitHub {
     owner = "FreeCAD";
     repo = "FreeCAD";
-    rev = "f3bdaaa55a6c03b297924c40819d23e4603fa55b";
-    sha256 = "1q1iy4i9k65v8z7h8a6r4bf5ycn124jp26xwp0xwbar4gnkx2jiq";
+    rev = "0f875168b67536fd859ed44e1fe50d9b0a11f223";
+    sha256 = "16aycnvs9p5590rhivbqympajfixfsy1sjljh3s8fq6kv9s64gaw";
   };
 
   nativeBuildInputs = [
