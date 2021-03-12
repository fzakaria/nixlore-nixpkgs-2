From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/61] pandoc: disable the test suite to fix the build
Date: Fri, 12 Mar 2021 20:28:18 +0000
Message-ID: <116096.patch.f17596c26017@nixpkgs.nixlore.dev>
In-Reply-To: <116096@nixpkgs.nixlore.dev>
References: <116096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116096/commits/f17596c260174ce488ed1b9542f696de352d2438
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like a recent update of a dependency has broken ~7 tests in Pandoc.
Upstream is aware of the issue.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 481794c44a97..0bfe615c31bf 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1669,4 +1669,7 @@ self: super: {
   # test suite doesn't compile anymore due to changed hunit/tasty APIs
   fullstop = dontCheck super.fullstop;
 
+  # https://github.com/jgm/pandoc/issues/7163
+  pandoc = dontCheck super.pandoc;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
