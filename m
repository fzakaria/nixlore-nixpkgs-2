From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/82] fix cachix build
Date: Mon, 13 Mar 2023 10:47:39 +0000
Message-ID: <220972.patch.f73d0e3084aa@nixpkgs.nixlore.dev>
In-Reply-To: <220972@nixpkgs.nixlore.dev>
References: <220972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220972/commits/f73d0e3084aa5b56ccdab416f61e008170e4aaeb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 094b9b5ed2ed..45cf4b5d4e92 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -103,6 +103,8 @@ in {
   rope-utf16-splay = doDistribute self.rope-utf16-splay_0_4_0_0;
   shake-cabal = doDistribute self.shake-cabal_0_2_2_3;
   libmpd = doJailbreak super.libmpd;
+  generics-sop = doJailbreak super.generics-sop;
+  microlens-th = doJailbreak super.microlens-th;
   # generically needs base-orphans for 9.4 only
   base-orphans = dontCheck (doDistribute super.base-orphans);
   generically = addBuildDepend self.base-orphans super.generically;
