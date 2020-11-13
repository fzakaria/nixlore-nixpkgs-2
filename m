From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/43] haskellPackages.pcg-random: Document when to reenable tests
Date: Fri, 13 Nov 2020 21:09:22 +0000
Message-ID: <103740.patch.4972b6fa3196@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740/commits/4972b6fa31962fc4e6db7f7a84e39bdb1ef5f023
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 985487f40afb..e512649ee45f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1477,8 +1477,10 @@ self: super: {
   # https://github.com/kowainik/stan/issues/408
   # Tests disabled because of: https://github.com/kowainik/stan/issues/409
   stan = doJailbreak (dontCheck super.stan);
+
   # 2020-11-19: Disabling tests with this issue: https://github.com/cchalmers/pcg-random/issues/10
-  pcg-random = dontCheck super.pcg-random;
+  # Issue has been fixed in 0.1.3.7, we can enable tests again, once stackage bumps the version
+  pcg-random = assert super.pcg-random.version == "0.1.3.6"; dontCheck super.pcg-random;
 
   # Use an already merged upstream patch fixing the build with primitive >= 0.7.2
   # The version bounds were correctly specified before, so we need to jailbreak as well
