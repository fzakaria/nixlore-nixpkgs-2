From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] haskellPackages.hls-splice-plugin: Disable tests
Date: Sat, 11 Sep 2021 02:48:11 +0000
Message-ID: <137340.patch.4a4e73761fc7@nixpkgs.nixlore.dev>
In-Reply-To: <137340@nixpkgs.nixlore.dev>
References: <137340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137340/commits/4a4e73761fc79564be4263a28328872346179062
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b4ee2e390132..d9b6854e21ab 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1932,5 +1932,7 @@ EOT
   # suite which is not part of the output of lsp.
   lsp-test = doDistribute (overrideCabal self.lsp-test_0_14_0_1 (old: { testTarget = "tests func-test"; }));
 
+  # 2021-09-14: Tests are flaky.
+  hls-splice-plugin = dontCheck super.hls-splice-plugin;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
