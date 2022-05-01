From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Sun, 01 May 2022 02:12:25 +0000
Message-ID: <119942.rc862414032@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r862414032
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -70,6 +134,7 @@ in
>  
>  , # TODO(@Ericson2314): Make always true and remove
>    strictDeps ? stdenv.hostPlatform != stdenv.buildPlatform
> +

there's a merge conflict caused by this

patch to fix
```diff
diff --cc pkgs/stdenv/generic/make-derivation.nix
index d1b93874a25,750e878e1ff..00000000000
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@@ -69,7 -129,8 +129,8 @@@ makeOverlayable (overrideAttrs
  , doInstallCheck ? config.doCheckByDefault or false
  
  , # TODO(@Ericson2314): Make always true and remove
 -  strictDeps ? stdenv.hostPlatform != stdenv.buildPlatform
 +  strictDeps ? if config.strictDepsByDefault then true else stdenv.hostPlatform != stdenv.buildPlatform
+ 
  , meta ? {}
  , passthru ? {}
  , pos ? # position used in error messages and for meta.position
```
