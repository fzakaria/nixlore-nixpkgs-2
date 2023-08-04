From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.gssapi: support cross compilation
Date: Fri, 04 Aug 2023 00:16:54 +0000
Message-ID: <247048.patch.540ff38c9cb4@nixpkgs.nixlore.dev>
In-Reply-To: <247048@nixpkgs.nixlore.dev>
References: <247048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247048/commits/540ff38c9cb4cd26ea7e6d1c358906caa487cd2a
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GSSAPI_SUPPORT_DETECT` defaults to true and instructs setup.py to
perform a sanity check before enabling each gss extension. that sanity
check is to `dlopen` the dependency, which fails for cross compilation.

setting `GSSAPI_SUPPORT_DETECT=false` enables all extensions, it simply
bypasses the `dlopen` check.
---
 pkgs/development/python-modules/gssapi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/gssapi/default.nix b/pkgs/development/python-modules/gssapi/default.nix
index 9b41e272b90a..30619532a4a5 100644
--- a/pkgs/development/python-modules/gssapi/default.nix
+++ b/pkgs/development/python-modules/gssapi/default.nix
@@ -33,6 +33,10 @@ buildPythonPackage rec {
       --replace 'get_output(f"{kc} gssapi --prefix")' '"${lib.getDev krb5}"'
   '';
 
+  env = lib.optionalAttrs (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) {
+    GSSAPI_SUPPORT_DETECT = "false";
+  };
+
   nativeBuildInputs = [
     cython
     krb5
