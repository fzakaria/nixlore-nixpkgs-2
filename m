From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmtk: 3.3.1 -> 3.3.2; fix darwin build
Date: Sun, 09 Jul 2023 11:15:54 +0000
Message-ID: <236810.rc1257462711@nixpkgs.nixlore.dev>
In-Reply-To: <236810.patch.e7c8cbc2b17e@nixpkgs.nixlore.dev>
References: <236810@nixpkgs.nixlore.dev> <236810.patch.e7c8cbc2b17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236810#discussion_r1257462711
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/cmtk/default.nix b/pkgs/applications/science/biology/cmtk/default.nix
> @@ -1,31 +1,47 @@
> [...]
> +  ] ++ lib.optionals stdenv.cc.isClang [
> +    llvmPackages.openmp
> +  ];
> +
>    env.NIX_CFLAGS_COMPILE = toString [
> -    "-std=c++11"
> +    (lib.optional stdenv.cc.isGNU "-std=c++11")
>      (lib.optional stdenv.cc.isClang "-Wno-error=c++11-narrowing")

```suggestion
    (lib.optionalString stdenv.cc.isGNU "-std=c++11")
    (lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing")
```
