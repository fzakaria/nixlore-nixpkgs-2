From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] haskellPackages.barbly: fix platforms meta attribute
Date: Fri, 17 Jun 2022 13:46:11 +0000
Message-ID: <178022.patch.9a3e8f3cd49a@nixpkgs.nixlore.dev>
In-Reply-To: <178022@nixpkgs.nixlore.dev>
References: <178022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178022/commits/9a3e8f3cd49ab4f19317ee7e40fbde00a3b0342d
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 +-
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 91e053a5cc05..718ba99a6e82 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -516,7 +516,7 @@ supported-platforms:
   alsa-mixer:                                   [ platforms.linux ]
   alsa-pcm:                                     [ platforms.linux ]
   alsa-seq:                                     [ platforms.linux ]
-  barbly:                                       [ platforms.linux ]
+  barbly:                                       [ platforms.darwin ]
   bindings-parport:                             [ platforms.linux ] # parport is a linux kernel component
   blake3:                                       [ platforms.x86 ] # uses x86 intrinsics
   btrfs:                                        [ platforms.linux ] # depends on linux
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 5ee78015a135..8d22803dc1f9 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -39633,7 +39633,7 @@ self: {
        ];
        description = "Create status bar menus for macOS from executables";
        license = lib.licenses.bsd3;
-       platforms = lib.platforms.linux;
+       platforms = lib.platforms.darwin;
        mainProgram = "barbly";
      }) {};
 
