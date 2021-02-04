From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-embedded: make gcc multi-lib (arm32 + thumb)
Date: Thu, 04 Feb 2021 18:23:22 +0000
Message-ID: <111321.rc570447355@nixpkgs.nixlore.dev>
In-Reply-To: <111321.patch.f053612885d5@nixpkgs.nixlore.dev>
References: <111321@nixpkgs.nixlore.dev> <111321.patch.f053612885d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111321#discussion_r570447355
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
> @@ -8,7 +8,7 @@ in lib.concatLists [
>    (lib.optional (p ? cpu) "--with-cpu=${p.cpu}")
>    (lib.optional (p ? abi) "--with-abi=${p.abi}")
>    (lib.optional (p ? fpu) "--with-fpu=${p.fpu}")
> -  (lib.optional (p ? float) "--with-float=${p.float}")
> +  (lib.optional (!targetPlatform.gcc.enableMultilib or false && (p ? float)) "--with-float=${p.float}") # --with-multilib-list conflicts with --with-float

```suggestion
  (lib.optional (!enableMultilib && (p ? float)) "--with-float=${p.float}") # --with-multilib-list conflicts with --with-float
```
I would make `enableMultilib` another parameter so things work even if it is overridden from the target platform
