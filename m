From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages: filter packages depending on filtered packages
Date: Mon, 11 Oct 2021 13:46:09 +0000
Message-ID: <141260.patch.7ff9ca1576a3@nixpkgs.nixlore.dev>
In-Reply-To: <141260@nixpkgs.nixlore.dev>
References: <141260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141260/commits/7ff9ca1576a39878eed472c89040402d5ddd63db
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should avoid the issue of having packages that cannot evaluate because they depend on broken packages.
---
 pkgs/build-support/coq/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
index 569b07cded63..da077a76fe17 100644
--- a/pkgs/build-support/coq/default.nix
+++ b/pkgs/build-support/coq/default.nix
@@ -16,6 +16,7 @@ in
   displayVersion ? {},
   release ? {},
   extraBuildInputs ? [],
+  propagatedBuildInputs ? [],
   namePrefix ? [ "coq" ],
   enableParallelBuilding ? true,
   extraInstallFlags ? [],
@@ -79,6 +80,8 @@ stdenv.mkDerivation (removeAttrs ({
         out = { homepage = "https://${domain}/${owner}/${repo}"; };
       }] {}) //
     optionalAttrs (fetched.broken or false) { coqFilter = true; broken = true; }) //
+    # Filter packages that depend on filtered packages
+    optionalAttrs (any (p: p.meta.coqFilter or false) propagatedBuildInputs) { coqFilter = true; } //
     (args.meta or {}) ;
 
 }
