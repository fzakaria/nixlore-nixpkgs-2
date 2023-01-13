From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 10:54:41 +0000
Message-ID: <209375.rc1069244988@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069244988
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +        nameValuePair dec.name (joinRelPath (drop commonAncestorLength dec.components))
> +      ) deconstructed);
> +    in
> +    assert assertMsg
> +      (isAttrs paths)
> +      "lib.path.difference: The given argument is of type ${typeOf paths}, but an attribute set was expected";
> +    {
> +      inherit commonAncestor subpaths;

```suggestion
      inherit commonPrefix suffix;
```

I still think this is the appropriate naming. Paths are sequences, they can have a prefix and a suffix. Directories have ancestors, but directories are trees. It's a completely different thing.

I actually prefer `prefix` for brevity even if it's less clear what it refers to, but I'm fine with making it explicit by calling it `commonPrefix`. I suggest indeed using singular `suffix`, because that will read nicely at the call site:

```nix
let
  paths = lib.path.difference { foo = /qux/foo; bar = /qux/bar; };
in paths.suffix.foo 
```
