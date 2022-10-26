From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Wed, 26 Oct 2022 06:19:50 +0000
Message-ID: <197639.rc1005264471@nixpkgs.nixlore.dev>
In-Reply-To: <197639.rc1004875369@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev> <197639.rc1004875369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#discussion_r1005264471
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
> @@ -37,7 +38,9 @@ in {
>    inherit gnuradio;
>    inherit (gnuradio) python;
>  
> -  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix { };
> +  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix {
> +    inherit darwin;

> It is required to fix the following error:

I understand that IOKit is needed, and I didn't mean to suggest to remove it. What I meant is that `callPackage` and also the `callPackage` that is created by `newScope` should know what is `darwin` and send that argument to `osmosdr`. I can't test it myself because I can't force nixpkgs to be evaluated as if I have a darwin system, but I was thinking about something like this (on top of current changes):

```diff
diff --git i/pkgs/applications/radio/gnuradio/wrapper.nix w/pkgs/applications/radio/gnuradio/wrapper.nix
index 89df489f70e..926022353e4 100644
--- i/pkgs/applications/radio/gnuradio/wrapper.nix
+++ w/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -24,7 +24,6 @@
 , harfbuzz
 , at-spi2-core
 , atk
-, darwin
 # For Adding additional GRC blocks
 , extraPackages ? []
 # For Adding additional python packaages
@@ -126,7 +125,7 @@ let
   );
 
   packages = import ../../../top-level/gnuradio-packages.nix {
-    inherit lib stdenv newScope darwin;
+    inherit lib stdenv newScope;
     gnuradio = unwrapped;
   };
   passthru = unwrapped.passthru // {
diff --git i/pkgs/top-level/gnuradio-packages.nix w/pkgs/top-level/gnuradio-packages.nix
index b23771059bb..1cd2c93da77 100644
--- i/pkgs/top-level/gnuradio-packages.nix
+++ w/pkgs/top-level/gnuradio-packages.nix
@@ -2,7 +2,6 @@
 , stdenv
 , newScope
 , gnuradio # unwrapped gnuradio
-, darwin
 }:
 
 lib.makeScope newScope ( self:
@@ -38,9 +37,7 @@ in {
   inherit gnuradio;
   inherit (gnuradio) python;
 
-  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix {
-    inherit darwin;
-  };
+  osmosdr = callPackage ../development/gnuradio-modules/osmosdr/default.nix { };
 
   ais = callPackage ../development/gnuradio-modules/ais/default.nix { };
 
```
