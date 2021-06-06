From: "ernestkz" <ernestkuznecovs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.reactive-banana: unrestrict bounds
Date: Sun, 06 Jun 2021 01:46:52 +0000
Message-ID: <125893.patch.4008a690340b@nixpkgs.nixlore.dev>
In-Reply-To: <125893@nixpkgs.nixlore.dev>
References: <125893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125893/commits/4008a690340b1a5a92411f040be22bbc04d72029
X-GitHub-Login: ErnestKz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix     | 4 +++-
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 2 --
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 14abf6e05491..4b090c160251 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1949,5 +1949,7 @@ EOT
     testTarget = "libarchive-test --test-options='-j1'";
   };
 
-  reactive-banana = super.reactive-banana.override { hashable = self.hashable_1_2_7_0; semigroups = self.semigroups_0_18_5;};
+  # unrestrict bounds for hashable and semigroups
+  # https://github.com/NixOS/nixpkgs/pull/125893
+  reactive-banana = doJailbreak super.reactive-banana;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 9ccba8aa3216..56e2791c4f1d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -122,8 +122,6 @@ extra-packages:
   - gi-gtk < 4.0                        # 2021-05-07: For haskell-gi 0.25 without gtk4
   - gi-gdkx11 == 3.0.11                 # 2021-05-07: For haskell-gi 0.25 without gtk4
   - ShellCheck == 0.7.1                 # 2021-05-09: haskell-ci 0.12.1 pins this version
-  - hashable < 1.3                      # required by reactive-banana 1.2.1.0
-  - semigroups < 0.19			# required by reactive-banana 1.2.1.0
 
 package-maintainers:
   abbradar:
