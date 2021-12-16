From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Thu, 16 Dec 2021 19:23:49 +0000
Message-ID: <147077.rc770857473@nixpkgs.nixlore.dev>
In-Reply-To: <147077.rc767179098@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.rc767179098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r770857473
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -761,4 +761,143 @@ runTests {
> [...]
> +    };
> +    expected = {
> +      a.b = 1;
> +      a.x = 1;
> +    };
> +  };
> +
> +  # If an attribute doesn't exist, it is treated as if it did with a value of {}

The reason I chose `{}` is because this allows easily setting nested attributes:

```
nix-repl> :p lib.updateManyAttrPaths [ { path = [ "a" "b" "c" ]; update = _: 10; } ] {}   
{ a = { b = { c = 10; }; }; }
```

This works because when it tries to recurse into `a` and finds that there's no such attribute, it creates it with a value of `{}`. The same for the next path element.

This wouldn't work if e.g. `null` were used instead in the current implementation, it would result in an error:
```
nix-repl> lib.updateManyAttrPaths [ { path = [ "a" "b" "c" ]; update = old: 10; } ] {} 
{ a = «error: updateManyAttrPaths: Path a.b.c needs to be updated, but path a of the given input is not an attribute set, so we can't update an attribute inside of it.»; }
```

But after thinking about this again, this default of `{}` really only makes sense for initializing these intermediate path elements. For the last path element of an update, I very much like your suggestion of making it configurable. I'll try to implement this.
