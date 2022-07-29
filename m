From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 14:26:02 +0000
Message-ID: <170215.rc933328563@nixpkgs.nixlore.dev>
In-Reply-To: <170215.patch.deda18bae8a3@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev> <170215.patch.deda18bae8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#discussion_r933328563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
> @@ -10,7 +10,13 @@ in lib.concatLists [
> [...]
> +    # musl explicitly rejects 128-bit long double on
> +    # powerpc64; see musl/arch/powerpc64/bits/float.h
> +    (if targetPlatform.isMusl
> +    then []
> +    else [
> +      "--with-long-double-128"
> +      "--with-long-double-format=ieee"
> +    ]))

```suggestion
    (lib.optionals (!targetPlatform.isMusl) [
      "--with-long-double-128"
      "--with-long-double-format=ieee"
    ])
```
