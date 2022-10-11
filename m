From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "krb5: use openssl_1_1"
Date: Tue, 11 Oct 2022 15:07:13 +0000
Message-ID: <195539.patch.9247a6667c5e@nixpkgs.nixlore.dev>
In-Reply-To: <195539@nixpkgs.nixlore.dev>
References: <195539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195539/commits/9247a6667c5e44bcd98f2f4415f0579bd0b1467a
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 498d67e45efa175e324f0811a613f9b6c5a55212.

not needed anymore after cfebc8fc6477d65cbb2387a715107a5eae60a298

This way, updating openssl_1_1 shouldn't be a darwin stdenv rebuild
anymore.
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10cd802c2294..b123d2482ae9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19410,8 +19410,6 @@ with pkgs;
 
   krb5 = callPackage ../development/libraries/kerberos/krb5.nix {
     inherit (buildPackages.darwin) bootstrap_cmds;
-    # TODO: can be removed once we have 1.20
-    openssl = openssl_1_1;
   };
   krb5Full = krb5;
   libkrb5 = krb5.override { type = "lib"; };
