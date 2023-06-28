From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] haskell.packages.ghc94.haskell-gi: add __CabalEagerPkgConfigWorkaround for some packages
Date: Wed, 28 Jun 2023 17:49:10 +0000
Message-ID: <240387.patch.766d462426fd@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387/commits/766d462426fdb3c1a2af6993bf916e4225ca8758
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index dc50f935231a..ec90844bfe27 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -170,6 +170,11 @@ in {
   cairo = __CabalEagerPkgConfigWorkaround (doJailbreak super.cairo);
   pango = __CabalEagerPkgConfigWorkaround (doJailbreak super.pango);
 
+  gi-cairo = __CabalEagerPkgConfigWorkaround super.gi-cairo;
+  gi-glib = __CabalEagerPkgConfigWorkaround super.gi-glib;
+  haskell-gi = __CabalEagerPkgConfigWorkaround super.haskell-gi;
+  haskell-gi-base = __CabalEagerPkgConfigWorkaround super.haskell-gi-base;
+
   # Pending text-2.0 support https://github.com/gtk2hs/gtk2hs/issues/327
   gtk = doJailbreak super.gtk;
 }
