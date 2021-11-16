From: "Henning Thielemann" <git@henning-thielemann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.lapack: disable tests because they do not run reliably
Date: Tue, 16 Nov 2021 11:27:40 +0000
Message-ID: <146231.patch.59c25c2e4811@nixpkgs.nixlore.dev>
In-Reply-To: <146231@nixpkgs.nixlore.dev>
References: <146231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146231/commits/59c25c2e4811bf73d68f46994db15367cf54f660
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 71e292927fcc..83e9ea32509f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -15,8 +15,8 @@ with haskellLib;
 
 self: super: {
 
-  # Tests exclude random-1.2, although it would work
-  lapack = doJailbreak super.lapack;
+  # There are numerical tests on random data, that may fail occasionally
+  lapack = dontCheck super.lapack;
 
   # Arion's test suite needs a Nixpkgs, which is cumbersome to do from Nixpkgs
   # itself. For instance, pkgs.path has dirty sources and puts a huge .git in the
