From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] haskellPackages.distribution-nixpkgs: drop now unnecessary override
Date: Fri, 03 Sep 2021 14:06:58 +0000
Message-ID: <136589.patch.796d31ab2210@nixpkgs.nixlore.dev>
In-Reply-To: <136589@nixpkgs.nixlore.dev>
References: <136589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136589/commits/796d31ab2210a4a19ae32cbd1d2e4c21480681cd
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating our hackage hashes tarball we also have access to the
latest version.
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 069b90f04372..0f3d54cec6c9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1950,12 +1950,4 @@ EOT
   # 2021-08-18: streamly-posix was released with hspec 2.8.2, but it works with older versions too.
   streamly-posix = doJailbreak super.streamly-posix;
 
-  distribution-nixpkgs = assert super.distribution-nixpkgs.version == "1.6.0";
-    overrideCabal super.distribution-nixpkgs {
-      version = "1.6.1";
-      revision = null;
-      sha256 = "136q893in07iw53m9pqr65h3mrnpvfda272bl4rq1b0z3hzpyhkm";
-      editedCabalFile = null;
-    };
-
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
