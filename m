From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] haskellPackages.xmonad-extras_0_17_0: build with matching releases
Date: Tue, 30 Nov 2021 21:24:56 +0000
Message-ID: <148075.patch.6bdb60a4055b@nixpkgs.nixlore.dev>
In-Reply-To: <148075@nixpkgs.nixlore.dev>
References: <148075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148075/commits/6bdb60a4055b23f468e355c5fb486bb34c14e357
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs xmonad and xmonad-contrib of the same version.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index af2775e53ffe..c150272d7dde 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -230,6 +230,11 @@ self: super: builtins.intersectAttrs super {
     xmonad = self.xmonad_0_17_0;
   };
 
+  xmonad-extras_0_17_0 = super.xmonad-extras_0_17_0.override {
+    xmonad = self.xmonad_0_17_0;
+    xmonad-contrib = self.xmonad-contrib_0_17_0;
+  };
+
   # wxc supports wxGTX >= 3.0, but our current default version points to 2.8.
   # http://hydra.cryp.to/build/1331287/log/raw
   wxc = (addBuildDepend self.split super.wxc).override { wxGTK = pkgs.wxGTK30; };
