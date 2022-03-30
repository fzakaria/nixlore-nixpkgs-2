From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] haskellPackages.graphql: keep aeson support disabled
Date: Wed, 30 Mar 2022 19:35:49 +0000
Message-ID: <166460.patch.38fe947cf444@nixpkgs.nixlore.dev>
In-Reply-To: <166460@nixpkgs.nixlore.dev>
References: <166460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166460/commits/38fe947cf44468234b8a7b83636efa73b9629788
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.0.3.0 hasn't introduced support for aeson 2.0
---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f5e386fba543..af5e1e447fa2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2241,7 +2241,7 @@ self: super: {
   # but with too strict lower bounds for our lts-18.
   # Disable aeson for now, future release should support it
   graphql =
-    assert super.graphql.version == "1.0.2.0";
+    assert super.graphql.version == "1.0.3.0";
     appendConfigureFlags [
       "-f-json"
     ] (lib.warnIf (lib.versionAtLeast self.hspec.version "2.9.0") "@NixOS/haskell: Remove jailbreak for graphql" doJailbreak super.graphql);
