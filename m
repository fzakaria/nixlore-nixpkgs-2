From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/41] haskellPackages.{evdev,evdev-streamly}: mark as linux only
Date: Mon, 29 Aug 2022 02:49:16 +0000
Message-ID: <188758.patch.8edc6b340b65@nixpkgs.nixlore.dev>
In-Reply-To: <188758@nixpkgs.nixlore.dev>
References: <188758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188758/commits/8edc6b340b65f0a82cf368b701a4fdc7fdc5b1e7
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index cb86dec38db7..13aa8810324c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -538,6 +538,8 @@ supported-platforms:
   dx9base:                                      [ platforms.windows ]
   dx9d3d:                                       [ platforms.windows ]
   dx9d3dx:                                      [ platforms.windows ]
+  evdev:                                        [ platforms.linux ]
+  evdev-streamly:                               [ platforms.linux ]
   geomancy:                                     [ platforms.x86 ] # x86 intrinsics
   gi-gtkosxapplication:                         [ platforms.darwin ]
   gtk-mac-integration:                          [ platforms.darwin ]
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 4915fb10e6be..d4b7c964341b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -92895,6 +92895,7 @@ self: {
        ];
        description = "Bindings to libevdev";
        license = lib.licenses.bsd3;
+       platforms = lib.platforms.linux;
      }) {inherit (pkgs) libevdev;};
 
   "evdev-streamly" = callPackage
@@ -92912,6 +92913,7 @@ self: {
        ];
        description = "Bridge for working with evdev and streamly";
        license = lib.licenses.bsd3;
+       platforms = lib.platforms.linux;
      }) {};
 
   "eve" = callPackage
