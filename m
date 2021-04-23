From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Make it easy to build everything as content-addressed
Date: Fri, 23 Apr 2021 09:15:40 +0000
Message-ID: <120316.patch.cc5b30c6ac03@nixpkgs.nixlore.dev>
In-Reply-To: <120316@nixpkgs.nixlore.dev>
References: <120316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120316/commits/cc5b30c6ac03273cfd76975ba83744a210f1704d
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a config field `contentAddressedByDefault` and an associated
environment variable `NIXPKGS_CA_BY_DEFAULT` to make every nixpkgs
derivation content-addressed by default
---
 pkgs/stdenv/generic/make-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 5b446b118269..2bceb9e4333e 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -89,7 +89,10 @@ in rec {
 
     , patches ? []
 
-    , __contentAddressed ? false
+    , __contentAddressed ?
+      (! attrs ? outputHash) # Fixed-output drvs can't be content addressed too
+      && (config.contentAddressedByDefault or false
+          || builtins.getEnv "NIXPKGS_CA_BY_DEFAULT" == "1")
 
     , ... } @ attrs:
 
