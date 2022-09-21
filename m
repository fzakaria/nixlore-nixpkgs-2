From: "Marcello Nuccio ARPAE" <mnuccio@arpae.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subversion: openssl_3 -> openssl_1_1 to fix https lock
Date: Wed, 21 Sep 2022 09:58:54 +0000
Message-ID: <192225.patch.46a819578420@nixpkgs.nixlore.dev>
In-Reply-To: <192225@nixpkgs.nixlore.dev>
References: <192225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192225/commits/46a819578420da2ed0fe78fb064ba183b54de5d6
X-GitHub-Login: mnuccioarpae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Subversion hangs when accessing an HTTPS repository.
Rollback to openssl_1_1 fixes the problem.

Setting `openssl = openssl_1_1` only for subversion is not enough.
I had to also set it for the `aprutil` instance used by the `serf`
library used by `subversion`. I do not know if this is a distinct bug.

I first reported the problem at
https://discourse.nixos.org/t/how-to-find-what-has-changed-between-two-builds-of-a-derivation/21854?u=mnuccioarpae
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2c7e1bbc93f..44d42dda9360 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21697,6 +21697,7 @@ with pkgs;
 
   serf = callPackage ../development/libraries/serf {
     openssl = openssl_1_1;
+    aprutil = aprutil.override { openssl = openssl_1_1; };
   };
 
   sfsexp = callPackage ../development/libraries/sfsexp {};
@@ -31372,6 +31373,7 @@ with pkgs;
     sublime-merge-dev;
 
   inherit (callPackages ../applications/version-management/subversion {
+    openssl = openssl_1_1;
     sasl = cyrus_sasl;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   }) subversion;
