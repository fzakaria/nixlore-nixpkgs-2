From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops 1.7: failed build in 23.05
Date: Sat, 25 Feb 2023 07:56:36 +0000
Message-ID: <217526.c1445024654@nixpkgs.nixlore.dev>
In-Reply-To: <217526@nixpkgs.nixlore.dev>
References: <217526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217526#issuecomment-1445024654
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a possible fix:
```
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/default.nix
@@ -2410,7 +2410,7 @@ lib.composeManyExtensions [

       # Stop infinite recursion by using bootstrapped pkg from nixpkgs
       bootstrapped-pip = super.bootstrapped-pip.override {
-        wheel = (pkgs.python3.pkgs.override {
+        wheel = (pkgs.python.pkgs.override {
           python = self.python;
         }).wheel;
       };
```
Package `python2Packages.bootstrapped-pip` tries to use default package `python3Packages.wheel`, and package `python2Packages.wheel` is required.

Is it possible to add such a fix, or is another way required?
