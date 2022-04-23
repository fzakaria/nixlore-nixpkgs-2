From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.types.submoduleWith`: Avoid `_key` collisions after `extendModules` (issue #168767)
Date: Sat, 23 Apr 2022 22:17:52 +0000
Message-ID: <168778.rc857040354@nixpkgs.nixlore.dev>
In-Reply-To: <168778.patch.224426ba6d43@nixpkgs.nixlore.dev>
References: <168778@nixpkgs.nixlore.dev> <168778.patch.224426ba6d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168778#discussion_r857040354
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -293,7 +293,7 @@ checkConfigOutput '^"a c"$' config.result ./functionTo/merging-attrs.nix
>  
>  # moduleType
>  checkConfigOutput '^"a b"$' config.resultFoo ./declare-variants.nix ./define-variant.nix
> -checkConfigOutput '^"a y z"$' config.resultFooBar ./declare-variants.nix ./define-variant.nix
> +checkConfigOutput '^"a b y z"$' config.resultFooBar ./declare-variants.nix ./define-variant.nix

I didn't recognize the problem at the time.

The assertion looks for `attrNames config.variants.foo.variants.bar.attrs`.

```
    attrs.a = 1;
    variants.foo.attrs.b = 1;
    variants.bar.attrs.y = 1;
    variants.foo.variants.bar.attrs.z = 1;
    variants.foo.variants.foo.attrs.c = 3;
```

`b` occurs in the `foo` variant, so it should also occur in the `foo`+`bar` variant.
