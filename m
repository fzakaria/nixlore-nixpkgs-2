From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/53] haskellPackages.Agda: drop now unnecessary upgrade override
Date: Tue, 21 Dec 2021 14:28:37 +0000
Message-ID: <151578.patch.9beb15dd66ec@nixpkgs.nixlore.dev>
In-Reply-To: <151578@nixpkgs.nixlore.dev>
References: <151578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151578/commits/9beb15dd66ec0fe87db843b87772622981721c8b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stackage LTS now distributes 2.6.2.1 by default.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4ad099ff93a2..43c133992a2d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2137,7 +2137,4 @@ self: super: {
   # https://github.com/ChrisPenner/jet/issues/1
   jet = doJailbreak super.jet;
 
-  # Use latest version until next Stackage LTS snapshot
-  Agda = doDistribute self.Agda_2_6_2_1;
-
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
