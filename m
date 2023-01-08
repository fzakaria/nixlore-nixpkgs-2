From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] haskellPackages.sockets: mark as broken
Date: Sun, 08 Jan 2023 17:23:42 +0000
Message-ID: <209724.patch.fe1774681f46@nixpkgs.nixlore.dev>
In-Reply-To: <209724@nixpkgs.nixlore.dev>
References: <209724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209724/commits/fe1774681f466453dacc98ebd8eee834caa7bde8
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build https://hydra.nixos.org/build/205128495/nixlog/2
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml       | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix           | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index da69fbb2ecea..22ce6fd8f9e8 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -4907,6 +4907,7 @@ broken-packages:
   - socket-activation
   - socketed
   - socketio
+  - sockets
   - sockets-and-pipes
   - socket-sctp
   - socket-unix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d52cc75bb1fd..175ffe274db0 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -265525,6 +265525,8 @@ self: {
        doHaddock = false;
        description = "High-level network sockets";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
+       broken = true;
      }) {};
 
   "sockets-and-pipes" = callPackage
