From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] haskellPackages.hashing: allow bytestring-0.11.*
Date: Sun, 20 Nov 2022 08:35:33 +0000
Message-ID: <202022.patch.4d26fe5c573e@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022/commits/4d26fe5c573e022f7790cf1be6d73fab3f58756b
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 520e266aaeb1..0f220a0fab95 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -311,6 +311,10 @@ self: super: {
   # https://github.com/haskell-nix/hnix-store/issues/180
   hnix-store-core_0_5_0_0 = doJailbreak super.hnix-store-core_0_5_0_0;
 
+  # Too strict upper bound on bytestring
+  # https://github.com/wangbj/hashing/issues/3
+  hashing = doJailbreak super.hashing;
+
   # Fails for non-obvious reasons while attempting to use doctest.
   focuslist = dontCheck super.focuslist;
   search = dontCheck super.search;
