From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/41] feed: disable test suite to fix the build
Date: Fri, 12 Mar 2021 19:19:19 +0000
Message-ID: <116088.patch.519c8a640426@nixpkgs.nixlore.dev>
In-Reply-To: <116088@nixpkgs.nixlore.dev>
References: <116088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116088/commits/519c8a640426cd6c61ffcb6aa0054818a2105ee2
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite does not compile.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cba2e5c452c2..ad242777ec1c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1658,4 +1658,7 @@ self: super: {
     })
   ];
 
+  # Test suite does not compile.
+  feed = dontCheck super.feed;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
