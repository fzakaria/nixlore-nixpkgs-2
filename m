From: "stuebinm" <stuebinm@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.*.conferer[-aeson,-hedis]: doJailbreak
Date: Wed, 02 Aug 2023 22:42:42 +0000
Message-ID: <246868.patch.86620f7e7ae0@nixpkgs.nixlore.dev>
In-Reply-To: <246868@nixpkgs.nixlore.dev>
References: <246868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246868/commits/86620f7e7ae09c4e588362c29e5d2de372567ee0
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 107ee99ac28f..9ea7c0b53bb9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2752,4 +2752,10 @@ self: super: {
 
   # The hackage source is somehow missing a file present in the repo (tests/ListStat.hs).
   sym = dontCheck super.sym;
+
+  # version bounds for text in the test suite (but not the libraries) are too low
+  # upstream issue: https://github.com/ludat/conferer/issues/115
+  conferer = doJailbreak super.conferer;
+  conferer-aeson = doJailbreak super.conferer-aeson;
+  conferer-hedis = doJailbreak super.conferer-hedis;
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
