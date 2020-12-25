From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] haskellPackages.attoparsec: jailbreak because of new version of Quickcheck
Date: Fri, 25 Dec 2020 20:11:24 +0000
Message-ID: <107593.patch.8f6e4a32872b@nixpkgs.nixlore.dev>
In-Reply-To: <107593@nixpkgs.nixlore.dev>
References: <107593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107593/commits/8f6e4a32872b08e75a004811ada4f54247bd5087
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 71228a9cd99f..65f4c4db58ce 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1534,4 +1534,8 @@ self: super: {
   # Break out of overspecified constraint on QuickCheck.
   psqueues = doJailbreak super.psqueues;
 
+  # Break out of overspecified constraint on QuickCheck.
+  # https://github.com/haskell/attoparsec/pull/168
+  attoparsec = doJailbreak super.attoparsec;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
