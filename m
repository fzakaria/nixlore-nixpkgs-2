From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Thu, 13 Apr 2023 17:35:02 +0000
Message-ID: <225401.rc1165838800@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1163267384@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1163267384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1165838800
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,106 @@
> [...]
> +      mkdir -p $out
> +      cp -ar ${vendorDir} $out/
> +
> +      runHook postInstall
> +    '';
> +
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";

Looking a bit more on `fetchurl`, it actually does essentially the following:

```patch
--- a/pkgs/build-support/php/build-php.nix
+++ b/pkgs/build-support/php/build-php.nix
@@ -76,8 +76,8 @@ let
       '';
 
       outputHashMode = "recursive";
-      outputHashAlgo = "sha256";
-      outputHash = finalAttrs.vendorHash;
+      outputHashAlgo = if finalAttrs ? vendorHash then null else "sha256";
+      outputHash = finalAttrs.vendorHash or "";
     });
   in {
     name = finalAttrs.pname;
```
