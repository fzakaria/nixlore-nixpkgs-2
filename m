From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Wed, 12 Oct 2022 21:42:53 +0000
Message-ID: <195197.c1276766532@nixpkgs.nixlore.dev>
In-Reply-To: <195197@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#issuecomment-1276766532
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The macos failure is actually an indication that `libmilter` is slightly broken there. To fix it, it needs this alteration:

```
--- a/pkgs/development/libraries/libmilter/default.nix
+++ b/pkgs/development/libraries/libmilter/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, m4 }:
+{ lib, stdenv, fetchurl, m4, fixDarwinDylibNames }:
 
 stdenv.mkDerivation rec {
   pname = "libmilter";
@@ -34,7 +34,11 @@ stdenv.mkDerivation rec {
 
   patches = [ ./install.patch ./sharedlib.patch ./glibc-2.30.patch ./darwin.patch ];
 
-  nativeBuildInputs = [ m4 ];
+  nativeBuildInputs = [ m4 fixDarwinDylibNames ];
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    fixDarwinDylibNames $out/lib/libmilter.dylib.1
+  '';
 
   meta = with lib; {
     description = "Sendmail Milter mail filtering API library";
```

and then the `libredirect` setup just needs to be altered to instead set `DYLD_PRELOAD` to `libredirect.dylib` in the darwin case.

Alternatively you can add `libredirect` to the `checkInputs` and let its setup hook do all the preload-setting for you.
