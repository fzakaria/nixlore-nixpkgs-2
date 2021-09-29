From: "Potato Hatsue" <1793913507@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] haskellPackages.nvfetcher: disable check
Date: Wed, 29 Sep 2021 21:47:40 +0000
Message-ID: <139967.patch.d55ffa5a2fd1@nixpkgs.nixlore.dev>
In-Reply-To: <139967@nixpkgs.nixlore.dev>
References: <139967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139967/commits/d55ffa5a2fd1fb9f0ed4ec93bd27f0990a2cb2f9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 6de0149a9980..9e30c5114db5 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -932,6 +932,8 @@ self: super: builtins.intersectAttrs super {
   # Runtime dependencies and CLI completion
   nvfetcher = generateOptparseApplicativeCompletion "nvfetcher" (overrideCabal
     super.nvfetcher (drv: {
+      # test needs network
+      doCheck = false;
       buildTools = drv.buildTools or [ ] ++ [ pkgs.buildPackages.makeWrapper ];
       postInstall = drv.postInstall or "" + ''
         wrapProgram "$out/bin/nvfetcher" --prefix 'PATH' ':' "${
