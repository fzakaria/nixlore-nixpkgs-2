From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hello: use autoconfCache to speed up configure script
Date: Tue, 10 May 2022 21:22:41 +0000
Message-ID: <172395.patch.524e8652e63d@nixpkgs.nixlore.dev>
In-Reply-To: <172395@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395/commits/524e8652e63d332156e478e875a0b1ffcc3e7745
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It reduces total build time from 17 seconds to 6.
---
 pkgs/applications/misc/hello/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index c82de2ae0277..46565ccb5731 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -5,6 +5,7 @@
 , nixos
 , testers
 , hello
+, autoconfCache
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   doCheck = true;
+  buildInputs = [ autoconfCache ];
 
   passthru.tests = {
     version = testers.testVersion { package = hello; };
