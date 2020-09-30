From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval of nixpkgs fails (flakes)
Date: Wed, 30 Sep 2020 21:56:52 +0000
Message-ID: <97176.c701668308@nixpkgs.nixlore.dev>
In-Reply-To: <97176@nixpkgs.nixlore.dev>
References: <97176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97176#issuecomment-701668308
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just happened to me. Problem stems from different implementations of fetchurl: I patched fetchurl/boot.nix to accept arbitrary arguments and rewrote fetchurl/default.nix to rewrite the nativeBuildInputs via // instead of overrideAttrs (admittedely there should be a better option).
```
--- a/pkgs/build-support/fetchurl/boot.nix
+++ b/pkgs/build-support/fetchurl/boot.nix
@@ -6,7 +6,8 @@ let mirrors = import ./mirrors.nix; in
 , urls ? []
 , sha256
 , name ? baseNameOf (toString url)
-}:
+, ...
+} @ args:
 
 import <nix/fetchurl.nix> {
   inherit system sha256 name;
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index c61df8ceb00..d973837f0d3 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -14,7 +14,8 @@
 , name ? "source"
 , ... } @ args:
 
-(fetchurl ({
+let
+ x = (fetchurl ({
   inherit name;
 
   recursiveHash = true;
@@ -46,7 +47,11 @@
       mv "$unpackDir" "$out"
     '') #*/
     + extraPostFetch;
-} // removeAttrs args [ "stripRoot" "extraPostFetch" ])).overrideAttrs (x: {
+  } // removeAttrs args [ "stripRoot" "extraPostFetch" ]));
+
+in
+  x // {
+    # .overrideAttrs (x: {
   # Hackety-hack: we actually need unzip hooks, too
   nativeBuildInputs = x.nativeBuildInputs ++ [ unzip ];
-})
+}
```
Now I am blocked with
```
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
error: --- EvalError ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
at: (66:63) in file: /nix/store/slnxn38ajknlz8r7qd1axf1b6ipd29j0-source/pkgs/os-specific/linux/shadow/default.nix

    65|     ''
    66|       substituteInPlace lib/nscd.c --replace /usr/sbin/nscd ${glibc.bin}/bin/nscd
      |                                                               ^
    67|     '';

attribute 'bin' missing
------------------------------------------------------------------------------------------ show-trace ------------------------------------------------------------------------------------------
trace: while evaluating 'optionalString'
at: (180:5) in file: /nix/store/slnxn38ajknlz8r7qd1axf1b6ipd29j0-source/lib/strings.nix

   179|     # String to return if condition is true
   180|     string: if cond then string else "";
      |     ^
   181| 

trace: from call site
at: (64:14) in file: /nix/store/slnxn38ajknlz8r7qd1axf1b6ipd29j0-source/pkgs/os-specific/linux/shadow/default.nix

    63| 
    64|   preBuild = stdenv.lib.optionalString (stdenv.hostPlatform.libc == "glibc")
      |              ^
    65|     ''
```
but I am not sure if it's due to my changes or a nxos-unstable change.
