From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] sccache: drop redundant dist-client feature
Date: Fri, 11 Dec 2026 23:23:25 +0000
Message-ID: <601084.patch.c03ce98e19c9@nixpkgs.nixlore.dev>
In-Reply-To: <601084@nixpkgs.nixlore.dev>
References: <601084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601084/commits/c03ce98e19c9aa2f8aedcbb0bfd50d0dd358c8bd
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sc/sccache/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index cf2757d6c589..219934df1dc5 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -10,6 +10,7 @@
   cacert,
   versionCheckHook,
   nix-update-script,
+  # Also build the sccache-dist server; distributed client support is always built
   distributed ? false,
 }:
 
@@ -53,7 +54,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildFeatures = lib.optionals distributed [
-    "dist-client"
     "dist-server"
   ];
 
