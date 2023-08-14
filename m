From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages.aeson: disable test suite on 32bit platforms
Date: Mon, 14 Aug 2023 18:20:04 +0000
Message-ID: <249170.patch.5781ca7999aa@nixpkgs.nixlore.dev>
In-Reply-To: <249170@nixpkgs.nixlore.dev>
References: <249170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249170/commits/5781ca7999aa7767f24e23eae30abf879088927c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures have to do with lowered double precision on such platforms.
They are reported upstream and will hopefully be fixed soon.
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 60606bc78d41..e951e0a08ce5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -195,7 +195,11 @@ self: super: {
       ];
     in
     {
-      aeson = aesonQuickCheckPatch super.aeson;
+      aeson = overrideCabal {
+        # aeson's test suite includes some tests with big numbers that fail on 32bit
+        # https://github.com/haskell/aeson/issues/1060
+        doCheck = !pkgs.stdenv.hostPlatform.is32bit;
+      } (aesonQuickCheckPatch super.aeson);
     }
   ) aeson
     ;
