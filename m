From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datefmt: init at 0.2.1
Date: Tue, 07 Dec 2021 21:42:00 +0000
Message-ID: <148822.c988282425@nixpkgs.nixlore.dev>
In-Reply-To: <148822@nixpkgs.nixlore.dev>
References: <148822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148822#issuecomment-988282425
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `pkgs/build-support/trivial-builders.nix`:
> Checks the command output contains the specified version
>
> Although simplistic, this test assures that the main program
> can run. While there's no substitute for a real test case,
> it does catch dynamic linking errors and such. It also provides
> some protection against accidentally building the wrong version,
> for example when using an 'old' hash in a fixed-output derivation.

This test can be run with `nix-build -A pkgs.datefmt.tests.version`
and is just a simple `datefmt --version |& grep -Fw 0.2.1` in this case.

There is also a treewide pr which will add this in the future:
```
--- a/pkgs/tools/misc/datefmt/default.nix
+++ b/pkgs/tools/misc/datefmt/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, datefmt, testVersion }:

 stdenv.mkDerivation rec {
   pname = "datefmt";
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {

   makeFlags = [ "PREFIX=$(out)" ];

+  passthru.tests.version = testVersion { package = datefmt; };
+
   meta = with lib; {
     homepage = "https://jb55.com/datefmt";
     description = "A tool that formats timestamps in text streams";
```
