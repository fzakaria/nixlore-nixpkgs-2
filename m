From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/40] haskellPackages.xmonad-contrib_0_17_0: build with matching xmonad
Date: Fri, 19 Nov 2021 12:21:38 +0000
Message-ID: <146621.patch.6f0f4a92b55a@nixpkgs.nixlore.dev>
In-Reply-To: <146621@nixpkgs.nixlore.dev>
References: <146621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146621/commits/6f0f4a92b55ab3c002ffb83cb36f5938ab3a37cf
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 83e9ea32509f..e9624cb90026 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2097,4 +2097,9 @@ EOT
     brick = self.brick_0_64_2;
   };
 
+  # Needs matching xmonad version
+  xmonad-contrib_0_17_0 = super.xmonad-contrib_0_17_0.override {
+    xmonad = self.xmonad_0_17_0;
+  };
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
