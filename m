From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] mozc: use install instead of cp/mv
Date: Sun, 27 Aug 2023 03:32:25 +0000
Message-ID: <251706.patch.bf913770a824@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706/commits/bf913770a824dbeb1603fc78643502bf32033707
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mozc/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
index 993bb4d4c2584..48244f825f1d7 100644
--- a/pkgs/development/libraries/mozc/default.nix
+++ b/pkgs/development/libraries/mozc/default.nix
@@ -94,7 +94,8 @@ buildBazelPackage {
       hash = "sha256-Mp7ya2tM6E0IKE6kOYSlRx6gZBS/DK1zAwyT6jvZxrY=";
       downloadToTemp = true;
       postFetch = ''
-        mv $downloadedFile $out/${name}.gz
+        mkdir -p "$out"
+        install -Dm444 "$downloadedFile" "$out/${name}.gz"
       '';
     })
     (fetchFromGitHub rec {
@@ -200,13 +201,11 @@ buildBazelPackage {
     installPhase = ''
       runHook preInstall
 
-      mkdir -p $out/share/licenses/mozc
-      cp ../LICENSE $out/share/licenses/mozc/LICENSE
-      cp data/installer/credits_en.html $out/share/licenses/mozc/Submodules
+      install -Dm444 -t $out/share/licenses/mozc ../LICENSE
+      install -Dm444 -t $out/share/licenses/mozc/Submodules data/installer/credits_en.html
 
-      mkdir -p $out/lib/mozc
-      cp bazel-bin/server/mozc_server $out/lib/mozc/mozc_server
-      cp bazel-bin/gui/tool/mozc_tool $out/lib/mozc/mozc_tool
+      install -Dm555 -t $out/lib/mozc bazel-bin/server/mozc_server
+      install -Dm555 -t $out/lib/mozc bazel-bin/gui/tool/mozc_tool
 
       runHook postInstall
     '';
