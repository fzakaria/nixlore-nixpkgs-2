From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] haskellPackages.wai-token-bucket-ratelimiter: relax bound on hspec
Date: Fri, 07 Apr 2023 22:13:02 +0000
Message-ID: <225231.patch.5f9381e69667@nixpkgs.nixlore.dev>
In-Reply-To: <225231@nixpkgs.nixlore.dev>
References: <225231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225231/commits/5f9381e696679d8aee2d2d3c05f950fc7206771f
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4fdb2108fae0..ef49ab976244 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2546,6 +2546,11 @@ self: super: {
   # https://github.com/tweag/webauthn/issues/166
   webauthn = dontCheck super.webauthn;
 
+  # Too strict lower bound on hspec
+  wai-token-bucket-ratelimiter =
+    assert lib.versionOlder self.hspec.version "2.10";
+    doJailbreak super.wai-token-bucket-ratelimiter;
+
   # doctest <0.19
   polysemy = doJailbreak super.polysemy;
 
