From: "Dmitry Ivankov" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] haskellPackages.Frames-streamly: fix build
Date: Tue, 04 May 2021 16:25:29 +0000
Message-ID: <121713.patch.df7e62ad4e78@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713/commits/df7e62ad4e78f6ff805c9b3ca855a619ca9e9cb1
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use relude_1_0_0_1 to satisfy bounds
- add missing file example_data/acs100k.csv [upstream issue](https://github.com/adamConnerSax/Frames-streamly/issues/1)

https://hydra.nixos.org/build/142525099/nixlog/1

ZHF: #122042
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 .../configuration-hackage2nix/broken.yaml                | 1 -
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0f2aa45b4bc5..4c93e6fa77a9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1870,4 +1870,13 @@ self: super: {
     ShellCheck = self.ShellCheck_0_7_1;
   };
 
+  Frames-streamly = overrideCabal (super.Frames-streamly.override { relude = super.relude_1_0_0_1; }) (drv: {
+    # https://github.com/adamConnerSax/Frames-streamly/issues/1
+    patchPhase = ''
+cat > example_data/acs100k.csv <<EOT
+"YEAR","REGION","STATEFIP","DENSITY","METRO","PUMA","PERWT","SEX","AGE","RACE","RACED","HISPAN","HISPAND","CITIZEN","LANGUAGE","LANGUAGED","SPEAKENG","EDUC","EDUCD","GRADEATT","GRADEATTD","EMPSTAT","EMPSTATD","INCTOT","INCSS","POVERTY"
+2006,32,1,409.6,3,2300,87.0,1,47,1,100,0,0,0,1,100,3,6,65,0,0,1,12,36000,0,347
+EOT
+    ''; });
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 62b381f7bc4f..f59c6a2f3404 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -1406,7 +1406,6 @@ broken-packages:
   - fraction
   - frag
   - Frames-map-reduce
-  - Frames-streamly
   - franchise
   - fraxl
   - freddy
