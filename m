From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGoModule: respect user-specified passthru
Date: Thu, 06 Apr 2023 21:32:48 +0000
Message-ID: <225051.patch.010277de84ba@nixpkgs.nixlore.dev>
In-Reply-To: <225051@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051/commits/010277de84ba988922adf23e8cb1ad3890c5ff62
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prioritize user-specified passthru arguments over those added by
buildGoModule.
---
 pkgs/build-support/go/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index afe97d12ea6a..a9c09f4ccbb5 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -307,7 +307,7 @@ let
 
     disallowedReferences = lib.optional (!allowGoReference) go;
 
-    passthru = passthru // { inherit go goModules vendorHash; };
+    passthru = { inherit go goModules vendorHash; } // passthru;
 
     meta = {
       # Add default meta information
