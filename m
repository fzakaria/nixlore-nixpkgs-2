From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 13 Apr 2023 00:06:12 +0000
Message-ID: <222981.rc1164785803@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.80e6630e56e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1164785803
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,117 @@
> [...]
> +stdenv.mkDerivation {
> +  src =
> +    with lib.fileset;
> +    unions [
> +      ./Makefile
> +      (suffixFileFilter ["c" "h"] ./src)
> +    ];
> +  sourceRoot = ./.;

Re-using `src` and `sourceRoot` is one of the key design decisions here. It makes a lot of sense and feels decently natural to people that already know about these attributes. `sourceRoot` is required here. I'd still need to update reference docs for this.

Some alternatives:
```nix
mkDerivation {
  src = with lib.fileset;
    toSource ./. (union [
      ./Makefile
      ./src
    ];
}
```

Problems:
- Not very clear that `./.` is just the entry point
- It would have to change the semantics of what it means to assign a string(-coercible) value to `src`. Previously it would always just copy the directory that string points to and make it writable. But with this it can copy not just the directory but also some parents of it, which is somewhat unintuitive. Not sure if that's a big problem though.

```nix
mkDerivation {
  entryPoint = ./.;
  fileset = with lib.fileset;
    union [
      ./Makefile
      ./src
    ];
}
```

Not a big fan of this, `src` is a clear indicator that we're specifying the source, whereas it's not as clear here.

```nix
mkDerivation {
  src.entryPoint = ./.;
  src.fileset = with lib.fileset;
    union [
      ./Makefile
      ./src
    ];
}
```

Not bad.
