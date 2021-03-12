From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/61] text-short: jailbreak to allow building with recent versions of tasty
Date: Fri, 12 Mar 2021 20:27:59 +0000
Message-ID: <116096.patch.ff2398ca54b1@nixpkgs.nixlore.dev>
In-Reply-To: <116096@nixpkgs.nixlore.dev>
References: <116096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116096/commits/ff2398ca54b1472711fc899e0981f3a6688ee89e
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7411778065f3..c0e34c75e5e4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -86,6 +86,7 @@ self: super: {
 
   # Tests require older tasty
   hzk = dontCheck super.hzk;
+  text-short = doJailbreak super.text-short;
 
   # Tests require a Kafka broker running locally
   haskakafka = dontCheck super.haskakafka;
