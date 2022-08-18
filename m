From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/: correct gnused conditionals
Date: Thu, 18 Aug 2022 20:57:42 +0000
Message-ID: <185972.rc949595558@nixpkgs.nixlore.dev>
In-Reply-To: <185972.patch.f16be229dcb9@nixpkgs.nixlore.dev>
References: <185972@nixpkgs.nixlore.dev> <185972.patch.f16be229dcb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185972#discussion_r949595558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
> @@ -159,6 +159,9 @@ stdenv.mkDerivation ({
>    nativeBuildInputs = [ texinfo which gettext ]
>      ++ (optional (perl != null) perl)
>      ++ (optional langAda gnatboot)
> +    # The builder relies on GNU sed (for instance, Darwin's `sed' fails with
> +    # "-i may not be used with stdin"), and `stdenvNative' doesn't provide it.
> +    ++ (optional buildPlatform.isDarwin gnused)

```suggestion
    ++ optional buildPlatform.isDarwin gnused
```
those braces are completely optiona like the ones above.
