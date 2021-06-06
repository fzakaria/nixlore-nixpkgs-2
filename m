From: "ernestkz" <ernestkuznecovs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.reactive-banana: specify dependency versions
Date: Sun, 06 Jun 2021 01:46:51 +0000
Message-ID: <125893.patch.ea229b894b15@nixpkgs.nixlore.dev>
In-Reply-To: <125893@nixpkgs.nixlore.dev>
References: <125893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125893/commits/ea229b894b1514e2d1a53f74dae19c46b9e96f04
X-GitHub-Login: ErnestKz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix       | 1 +
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ee94b13bfbe3..14abf6e05491 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1949,4 +1949,5 @@ EOT
     testTarget = "libarchive-test --test-options='-j1'";
   };
 
+  reactive-banana = super.reactive-banana.override { hashable = self.hashable_1_2_7_0; semigroups = self.semigroups_0_18_5;};
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 56e2791c4f1d..9ccba8aa3216 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -122,6 +122,8 @@ extra-packages:
   - gi-gtk < 4.0                        # 2021-05-07: For haskell-gi 0.25 without gtk4
   - gi-gdkx11 == 3.0.11                 # 2021-05-07: For haskell-gi 0.25 without gtk4
   - ShellCheck == 0.7.1                 # 2021-05-09: haskell-ci 0.12.1 pins this version
+  - hashable < 1.3                      # required by reactive-banana 1.2.1.0
+  - semigroups < 0.19			# required by reactive-banana 1.2.1.0
 
 package-maintainers:
   abbradar:
