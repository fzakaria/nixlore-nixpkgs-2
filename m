From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/38] haskellPackages.photoname: disable test suite requiring stack
Date: Thu, 02 Dec 2021 23:54:31 +0000
Message-ID: <148359.patch.87c14165debe@nixpkgs.nixlore.dev>
In-Reply-To: <148359@nixpkgs.nixlore.dev>
References: <148359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148359/commits/87c14165debe5404affde9cc78280383bbc23bf8
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a0ce8333c0e6..bd5692456ddd 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2123,4 +2123,7 @@ EOT
   # build newer version for `pkgs.shellcheck`
   ShellCheck_0_8_0 = doDistribute super.ShellCheck_0_8_0;
 
+  # test suite requires stack to run, https://github.com/dino-/photoname/issues/24
+  photoname = dontCheck super.photoname;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
