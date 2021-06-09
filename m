From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move CompCert into coqPackages.
Date: Wed, 09 Jun 2021 10:52:17 +0000
Message-ID: <126214.c857594411@nixpkgs.nixlore.dev>
In-Reply-To: <126214@nixpkgs.nixlore.dev>
References: <126214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126214#issuecomment-857594411
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I've confirmed this hypothesis with this patch:
```diff
diff --git a/pkgs/development/coq-modules/compcert/default.nix b/pkgs/development/coq-modules/compcert/default.nix
index fe7a6b325ed..69de417fae3 100644
--- a/pkgs/development/coq-modules/compcert/default.nix
+++ b/pkgs/development/coq-modules/compcert/default.nix
@@ -64,7 +64,7 @@ let compcert = mkCoqDerivation rec {
   };
 }; in
 compcert.overrideAttrs (o:
-  let useExternalFlocq = with lib.versions; range "3.8" "3.9" o.version; in
+  let useExternal = with lib.versions; range "3.8" "3.9" o.version; in
   {
     patches = with versions; switch [ coq.version o.version ] [
       { cases = [ (range "8.11" "8.11") "3.7" ];
@@ -110,14 +110,14 @@ compcert.overrideAttrs (o:
       }
     ] [];
 
-    propagatedBuildInputs = optional useExternalFlocq [ flocq ];
+    propagatedBuildInputs = optional useExternal [ flocq ];
 
     configurePhase = ''
       ./configure -clightgen \
       -prefix $out \
       -coqdevdir $lib/lib/coq/${coq.coq-version}/user-contrib/compcert/ \
       -toolprefix ${tools}/bin/ \
-      ${optionalString useExternalFlocq "-use-external-Flocq"} \
+      ${optionalString useExternal "-use-external-Flocq -use-external-MenhirLib"} \
       ${if stdenv.isDarwin then "x86_64-macosx" else "x86_64-linux"}
     '';
   }
```
Running `NIXPKGS_ALLOW_UNFREE=1 nix build -f . coqPackages_8_12.compcert` leads to a failure:
```
builder for '/nix/store/1bilyyk0inl54wrq37shv783v7v2rm4l-coq8.12-compcert-3.8.drv' failed with exit code 2; last 10 log lines:
  COQC lib/Wfsimpl.v
  COQC cparser/Parser.v
  File "./cparser/Parser.v", line 11, characters 23-27:
  Error: Cannot find a physical path bound to logical path matching suffix
  <> and prefix MenhirLib.
  
  make[1]: *** [Makefile:224: cparser/Parser.vo] Error 1
  make[1]: *** Waiting for unfinished jobs....
  make[1]: Leaving directory '/build/source'
  make: *** [Makefile:155: all] Error 2
[0 built (1 failed), 2 copied (471.0 MiB), 82.1 MiB DL]
error: build of '/nix/store/1bilyyk0inl54wrq37shv783v7v2rm4l-coq8.12-compcert-3.8.drv' failed
```
In passing, building with 8.13 leads to a different failure:
```
  make[1]: *** [Makefile:224: cparser/Parser.vo] Error 1
  make[1]: *** Waiting for unfinished jobs....
  File "./lib/Coqlib.v", line 1041, characters 0-76:
  Warning: The default value for hint locality is currently "local" in a
  section and "global" otherwise, but is scheduled to change in a future
  release. For the time being, adding hints outside of sections without
  specifying an explicit locality is therefore deprecated. It is recommended to
  use "export" whenever possible. [deprecated-hint-without-locality,deprecated]
  make[1]: Leaving directory '/build/source'
  make: *** [Makefile:155: all] Error 2
```
This looks like yet another bug (warnings should not be fatal and there is no apparent reason why this change would make them so). cc @xavierleroy
