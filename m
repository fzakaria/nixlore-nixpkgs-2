From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.attoparsec: jailbreak because of new version of Quickcheck
Date: Sat, 02 Jan 2021 02:23:18 +0000
Message-ID: <108188.patch.2cc678e5168c@nixpkgs.nixlore.dev>
In-Reply-To: <108188@nixpkgs.nixlore.dev>
References: <108188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108188/commits/2cc678e5168ce9ea927e0595df8dd307968da8ac
X-GitHub-Login: cdepillabout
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
