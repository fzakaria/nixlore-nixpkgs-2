From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/: correct gnused conditionals
Date: Mon, 15 Aug 2022 10:38:20 +0000
Message-ID: <185972.rc945605638@nixpkgs.nixlore.dev>
In-Reply-To: <185972.rc943863837@nixpkgs.nixlore.dev>
References: <185972@nixpkgs.nixlore.dev> <185972.rc943863837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185972#discussion_r945605638
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -163,10 +163,15 @@ stdenv.mkDerivation ({
> [...]
> +
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ texinfo which gettext ]
>      ++ (optional (perl != null) perl)
>      ++ (optional langAda gnatboot)
> +    # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
> +    # "-i may not be used with stdin"), and `stdenvNative' doesn't provide it.
> +    ++ (optional hostPlatform.isDarwin gnused)

```suggestion
    ++ optional buildPlatform.isDarwin gnused
```

The comment says it will be run by the builder; supposedly not by the produced compiler.
I suppose darwin -> linux cross was broken by this.
