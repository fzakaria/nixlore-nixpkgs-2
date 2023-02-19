From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/31] mkDerivation: Do not expose passthru input attribute when __cleanAttrs
Date: Sun, 19 Feb 2023 23:30:56 +0000
Message-ID: <217243.patch.89ff7055be56@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/89ff7055be569c62fbac08bcd585d244bd22245d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 6bdff2e8e6bc..eb69a0130146 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -579,12 +579,13 @@ lib.extendDerivation
        disallowedRequisites = [ ];
      });
 
-     inherit meta passthru overrideAttrs;
-   } //
+     inherit meta overrideAttrs;
+   }
+   // lib.optionalAttrs (! attrs.__cleanAttrs or false) { inherit passthru; }
    # Pass through extra attributes that are not inputs, but
    # should be made available to Nix expressions using the
    # derivation (e.g., in assertions).
-   passthru)
+   // passthru)
   (
     let
       drvAttrs = derivationArg // lib.optionalAttrs envIsExportable checkedEnv;
