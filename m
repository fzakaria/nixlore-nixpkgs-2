From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix cross
Date: Sun, 18 Jun 2023 19:28:51 +0000
Message-ID: <237241.rc1233363969@nixpkgs.nixlore.dev>
In-Reply-To: <237241.patch.b949778bed83@nixpkgs.nixlore.dev>
References: <237241@nixpkgs.nixlore.dev> <237241.patch.b949778bed83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237241#discussion_r1233363969
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonAutoFeatures = "auto";
>    mesonFlags = [
>      (lib.mesonBool "static-build" stdenv.hostPlatform.isStatic)
> -    (lib.mesonBool "tests" finalAttrs.doCheck)
> +    (lib.mesonBool "tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform && finalAttrs.doCheck))

```suggestion
    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
```

includes the result of canExecute in make-derivation
