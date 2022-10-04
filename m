From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stdenv.mkDerivation: allow to remove "intermediate args"
Date: Tue, 04 Oct 2022 19:43:12 +0000
Message-ID: <194475.patch.4e46bb72be9b@nixpkgs.nixlore.dev>
In-Reply-To: <194475@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475/commits/4e46bb72be9b99fa70dcff2f2b33939e98ef7848
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful to remove intermediate/temporary arguments used in
`finalAttrs`-style derivations.
---
 pkgs/stdenv/generic/make-derivation.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 50d4b58615b5..39e098e63b4b 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -296,8 +296,10 @@ else let
        "nativeCheckInputs" "nativeInstallCheckInputs"
        "__darwinAllowLocalNetworking"
        "__impureHostDeps" "__propagatedImpureHostDeps"
-       "sandboxProfile" "propagatedSandboxProfile"]
-       ++ lib.optional (__structuredAttrs || envIsExportable) "env"))
+       "sandboxProfile" "propagatedSandboxProfile"
+       "removeFromBuilderEnv"]
+       ++ lib.optional (__structuredAttrs || envIsExportable) "env"
+       ++ (attrs.removeFromBuilderEnv or [])))
     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
       name =
         let
