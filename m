From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: allow enabling and disabling features
Date: Thu, 22 Jun 2023 22:51:31 +0000
Message-ID: <239240.rc1239098177@nixpkgs.nixlore.dev>
In-Reply-To: <239240.patch.77ff76f711b4@nixpkgs.nixlore.dev>
References: <239240@nixpkgs.nixlore.dev> <239240.patch.77ff76f711b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239240#discussion_r1239098177
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
> @@ -6,12 +6,14 @@
> [...]
>  , confFile ? null
>  , plugins ? [ ]
> +, features ? [ ]
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  featureSubcommand = if builtins.length features > 0 then "--features=" + (lib.concatStringsSep "," features) else "";

How about something along the lines of the following? :)

(though some don't like the chained `${}` I've used)

```patch
diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
index 00eb7cf2765..7df8461fed3 100644
--- a/pkgs/servers/keycloak/default.nix
+++ b/pkgs/servers/keycloak/default.nix
@@ -3,7 +3,6 @@
 , fetchzip
 , makeWrapper
 , jre
-, writeText
 , nixosTests
 , callPackage
 , confFile ? null
@@ -11,9 +10,7 @@
 , features ? [ ]
 }:
 
-let
-  featureSubcommand = if builtins.length features > 0 then "--features=" + (lib.concatStringsSep "," features) else "";
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "keycloak";
   version = "21.1.1";
 
@@ -47,7 +44,7 @@ in stdenv.mkDerivation rec {
     patchShebangs bin/kc.sh
     export KC_HOME_DIR=$(pwd)
     export KC_CONF_DIR=$(pwd)/conf
-    bin/kc.sh build ${featureSubcommand}
+    bin/kc.sh build ${lib.optionalString (features != [ ]) "--features=${lib.concatStringsSep "," features}"}
 
     runHook postBuild
   '';
```

Not blocking.
