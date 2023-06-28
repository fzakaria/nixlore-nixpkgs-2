From: "0x120581f" <0x120581f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodes: 1.3.0 -> 1.4.1
Date: Wed, 28 Jun 2023 15:20:07 +0000
Message-ID: <240307.rc1245394275@nixpkgs.nixlore.dev>
In-Reply-To: <240307.rc1245110654@nixpkgs.nixlore.dev>
References: <240307@nixpkgs.nixlore.dev> <240307.rc1245110654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240307#discussion_r1245394275
X-GitHub-Login: 0x120581f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcodes/default.nix b/pkgs/development/tools/xcodes/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "xcodes";
> -  version = "1.3.0";
> +  version = "1.4.1";
>  
>    src = fetchurl {
>      url = "https://github.com/XcodesOrg/xcodes/releases/download/${finalAttrs.version}/xcodes.zip";
> -    hash = "sha256:0cqb0gfb80xrnm4fipr46kbzqz2kicc13afhdxkbifzm4k83any5";
> +    hash = "sha256:1ff2ayx7hig1aamqpzg72gn2rdf6vp49amsbykv4az4dxbcwbm9y";

That makes sense of an error message earlier:

```nix
error: hash mismatch in fixed-output derivation '/nix/store/whl7wr2kpdczqb5qfn3fvy6p3jxknnsh-xcodes.zip.drv':
         specified: sha256-zVs10CT1u7hmb9CpERiLU3z81zQk3+hItbkDtNwDCzM=
            got:    sha256-PtXF2eqNfEX29EtXlcjdxrUs7BPn/YurUuFFeLpXwrk=
error: 1 dependencies of derivation '/nix/store/r02h7pxfdkd9qwb6q8s6sdhgg39bagz0-xcodes-1.4.1.drv' failed to build
[1] 0x120581f@macmini-C07CP0N2PJJ9> git diff                                                                                                                                                                                               ~/Developer/github/0x120f81f/nixpkgs
diff --git a/pkgs/development/tools/xcodes/default.nix b/pkgs/development/tools/xcodes/default.nix
index 0309e29cae6..a2607357de9 100644
--- a/pkgs/development/tools/xcodes/default.nix
+++ b/pkgs/development/tools/xcodes/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcodes";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchurl {
     url = "https://github.com/XcodesOrg/xcodes/releases/download/${finalAttrs.version}/xcodes.zip";
-    hash = "sha256:0cqb0gfb80xrnm4fipr46kbzqz2kicc13afhdxkbifzm4k83any5";
+    hash = "sha256:0cqb0gfb80xrnm4fipr46kbzqz2kicc13afhdxkbifzm4k83anyd";
   };
 
   nativeBuildInputs = [ unzip ];
```
which required: 
```nix
nix-hash --type sha256 --to-base32 PtXF2eqNfEX29EtXlcjdxrUs7BPn/YurUuFFeLpXwrk=
```
to fix

fixed in: https://github.com/NixOS/nixpkgs/commit/7ea23237d1ae34e07a044e8dfc07ee53eb5ed4fa
