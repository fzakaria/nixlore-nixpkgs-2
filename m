From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] rPackages.Rhdf5lib: propagate hdf5 dependency
Date: Thu, 05 May 2022 01:28:49 +0000
Message-ID: <171597.patch.42caad601b9d@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597/commits/42caad601b9d6073bbb57d4a6846c5cc3c338dac
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that depend on Rhdf5lib also require the dev hdf5 outputs
for correct functionality.
---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 399370167762..96eb2364d3f6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1296,6 +1296,10 @@ let
       RGL_USE_NULL = "true";
     });
 
+    Rhdf5lib = old.Rhdf5lib.overrideDerivation (attrs: {
+      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ pkgs.hdf5.dev ];
+    });
+
     RNifti = old.RNifti.overrideDerivation (attrs: {
       patches = [ ./patches/RNifti.patch ];
     });
