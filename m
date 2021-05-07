From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/31] haskellPackages.haggle: remove unnecessary override
Date: Fri, 07 May 2021 22:02:02 +0000
Message-ID: <122117.patch.e4633b8a6808@nixpkgs.nixlore.dev>
In-Reply-To: <122117@nixpkgs.nixlore.dev>
References: <122117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122117/commits/e4633b8a6808d8ecfd03d5f566ff05188f775ba0
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream was very quick about relaxing the bound on ref-tf.
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a84c34df7b07..2ddce1a55145 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1881,8 +1881,4 @@ self: super: {
       sha256 = "10npa8nh2413n6p6qld795qfkbld08icm02bspmk93y0kabpgmgm";
     });
 
-  # Too strict bounds on ref-tf
-  # https://github.com/travitch/haggle/issues/4
-  haggle = doJailbreak super.haggle;
-
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
