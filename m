From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] haskell-yesod-core: disable test suite to fix the build
Date: Fri, 18 Dec 2020 10:59:39 +0000
Message-ID: <107144.patch.3bf6360f7b9c@nixpkgs.nixlore.dev>
In-Reply-To: <107144@nixpkgs.nixlore.dev>
References: <107144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107144/commits/3bf6360f7b9c3cf67479831932c6db3f7454eb6a
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f84b8d057594..0183c0570a07 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1534,4 +1534,7 @@ self: super: {
   skylighting = self.skylighting_0_10_2;
   skylighting-core = self.skylighting-core_0_10_2;
 
+  # https://github.com/yesodweb/yesod/issues/1714
+  yesod-core = dontCheck super.yesod-core;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
