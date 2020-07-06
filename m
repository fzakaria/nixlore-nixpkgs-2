From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/39] haskell-streaming-commons: update to version 2.2.2.1 to avoid test suite bug
Date: Mon, 06 Jul 2020 14:34:43 +0000
Message-ID: <92461.patch.5e2890288ccc@nixpkgs.nixlore.dev>
In-Reply-To: <92461@nixpkgs.nixlore.dev>
References: <92461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92461/commits/5e2890288ccc1ab0ef054a2d224a142263bf56f4
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cf32796c6e80..50b68dbf9249 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1410,4 +1410,8 @@ self: super: {
     url = "https://github.com/jkff/splot/commit/a6710b05470d25cb5373481cf1cfc1febd686407.patch";
     sha256 = "1c5ck2ibag2gcyag6rjivmlwdlp5k0dmr8nhk7wlkzq2vh7zgw63";
   });
+
+  # The current LTS 15.x version has a bug in the test suite.
+  streaming-commons = self.streaming-commons_0_2_2_1;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
