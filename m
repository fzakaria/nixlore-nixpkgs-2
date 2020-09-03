From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: use qt-5 mkDerivation for wrapQtAppsHook
Date: Thu, 03 Sep 2020 09:31:16 +0000
Message-ID: <96985.c686371201@nixpkgs.nixlore.dev>
In-Reply-To: <96985@nixpkgs.nixlore.dev>
References: <96985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96985#issuecomment-686371201
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wrapQtAppsHook exists to do this for us. If you change the deriver from stdenv.mkDerivation to mkDerivation it will add the hook automatically. Also note, while those seem to be named exactly the same, mkDerivation will come from the qt5 attribute set because of the callPackage function (that I believe) this package should be using. You should also condition it's adding on optionals enableQt.

Correct. But, since octave is an interpreter, and it's build is so heavy, I'd argue we need an external wrapper derivation, so we would also be able to have a `octave.withPackages` interface, see https://github.com/NixOS/nixpkgs/issues/65398 and [this comment](https://github.com/NixOS/nixpkgs/issues/86284#issuecomment-622353703).

I thought I would be able to postpone this until the 6.0.0 release, which I can't wait to get a hold on for a long time now.

Something modeled after `wrapNeovim` and `wrapMpv` could be done (see https://github.com/NixOS/nixpkgs/pull/88620/files). This change should also start with this:

```diff
diff --git i/pkgs/development/interpreters/octave/default.nix w/pkgs/development/interpreters/octave/default.nix
index 06d69ed8117..e4b527eaa6e 100644
--- i/pkgs/development/interpreters/octave/default.nix
+++ w/pkgs/development/interpreters/octave/default.nix
@@ -148,6 +148,7 @@ stdenv.mkDerivation rec {
   passthru = {
     inherit version;
     sitePath = "share/octave/${version}/site";
+    inherit enableQt enableJIT enableJava enableReadline;
   };
 
   meta = {
```
