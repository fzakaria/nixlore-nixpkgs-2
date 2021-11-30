From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] haskellPackages.xmonad*_0_17_0: build on Hydra
Date: Tue, 30 Nov 2021 21:24:57 +0000
Message-ID: <148075.patch.512c0ee78a8d@nixpkgs.nixlore.dev>
In-Reply-To: <148075@nixpkgs.nixlore.dev>
References: <148075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148075/commits/512c0ee78a8dcfc74758108822247f1205cbf909
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it easier to spot regressions and gives binary cache to downstream
users.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index c150272d7dde..df3c42b5de3e 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -226,14 +226,14 @@ self: super: builtins.intersectAttrs super {
   xmonad_0_17_0 = doDistribute (appendPatch ./patches/xmonad_0_17_0-nix.patch (super.xmonad_0_17_0));
 
   # Need matching xmonad version
-  xmonad-contrib_0_17_0 = super.xmonad-contrib_0_17_0.override {
+  xmonad-contrib_0_17_0 = doDistribute (super.xmonad-contrib_0_17_0.override {
     xmonad = self.xmonad_0_17_0;
-  };
+  });
 
-  xmonad-extras_0_17_0 = super.xmonad-extras_0_17_0.override {
+  xmonad-extras_0_17_0 = doDistribute (super.xmonad-extras_0_17_0.override {
     xmonad = self.xmonad_0_17_0;
     xmonad-contrib = self.xmonad-contrib_0_17_0;
-  };
+  });
 
   # wxc supports wxGTX >= 3.0, but our current default version points to 2.8.
   # http://hydra.cryp.to/build/1331287/log/raw
