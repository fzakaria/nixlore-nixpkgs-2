From: "Cameron Durham" <u64.cam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earthly: 0.6.23 -> 0.7.2
Date: Sun, 02 Apr 2023 08:09:45 +0000
Message-ID: <224335.patch.f11402d37110@nixpkgs.nixlore.dev>
In-Reply-To: <224335@nixpkgs.nixlore.dev>
References: <224335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224335/commits/f11402d37110b999732410f2e878a99822a9cb4c
X-GitHub-Login: camerondurham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/earthly/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/earthly/default.nix b/pkgs/development/tools/earthly/default.nix
index cb76c5387dfc..c52d809474cb 100644
--- a/pkgs/development/tools/earthly/default.nix
+++ b/pkgs/development/tools/earthly/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "earthly";
-  version = "0.6.23";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "earthly";
     repo = "earthly";
     rev = "v${version}";
-    sha256 = "sha256-RbLAnk2O7wqY0OQLprWuRDUWMicqcLOPia+7aRuXbsk=";
+    sha256 = "sha256-b7at8Hjt3ZH7UjD1FLgQ4C1TE+XLqm7+WI4aBn1tikI=";
   };
 
-  vendorSha256 = "sha256-MDyQ9Wn5A5F5CQCfEXzkXZi/Fg6sT/Ikv+Y7fvLY8LA=";
+  vendorSha256 = "sha256-CXbS7MSq2fwm5M325szZogW+qDEMuDidlMt89Cm3Gg4=";
 
   ldflags = [
     "-s" "-w"
@@ -19,6 +19,12 @@ buildGoModule rec {
     "-X main.DefaultBuildkitdImage=earthly/buildkitd:v${version}"
   ];
 
+  # These packages should not be required for the CLI binary to build, without these the CLI seems to work as expected
+  excludedPackages = [
+    "ast"
+    "util/deltautil"
+  ];
+
   BUILDTAGS = "dfrunmount dfrunsecurity dfsecrets dfssh dfrunnetwork";
   preBuild = ''
     makeFlagsArray+=(BUILD_TAGS="${BUILDTAGS}")
@@ -29,7 +35,6 @@ buildGoModule rec {
 
   postInstall = ''
     mv $out/bin/debugger $out/bin/earthly-debugger
-    mv $out/bin/shellrepeater $out/bin/earthly-shellrepeater
   '';
 
   meta = with lib; {
