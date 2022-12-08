From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Thu, 08 Dec 2022 00:23:19 +0000
Message-ID: <200718.rc1042805854@nixpkgs.nixlore.dev>
In-Reply-To: <200718.rc1038656582@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev> <200718.rc1038656582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#discussion_r1042805854
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,373 @@
> [...]
> +  `normalise p != normalise q => $(stat ${p}) != $(stat ${q})`
> +
> +  Note: This law only holds if trailing slashes are not persisted, see the [trailing slashes decision](#trailing-slashes)
> +
> +### `difference`
> +
> +```haskell
> +difference :: AttrsOf Path -> { commonPrefix :: Path; suffix :: AttrsOf String; }

Since a path is a sequence of nodes in a tree, the correct term for the object of interest is "prefix", not "ancestor". The latter applies to the relations of nodes, not elements in a path.

```haskell
commonPrefix :: AttrsOf Path -> { prefix :: Path; suffix :: AttrsOf String }
```

Using `suffix` does not only save us characters, but also reads more natural when accessing it:

```nix
(commonPrefix { a = /abc/def; b = /abc/xzy; }).suffix.b
```

I'm not the biggest fan of taking a list. With @infinisil we crystallised a few key ideas about the library, also based on your feedback (specifically: keeping the type surface small), and one of them was that it should be as general as possible such that one can implement convenience functions on top of it in a straighforward manner.

That way we can keep the library itself slim, since consumers can just make their own thing easily, and we can adopt the convenience functions into the library once they start to proliferate.

A list has strictly less information than an attrset, and can always be projected down from the attrset, but not the other way around.

```nix
{ 
commonPrefixList = xs:
  let
    intermediate = commonPrefix (listToAttrs (imap0 (i: x: { ${toString i} = x; })));
  in { prefix = intermediate.prefix; suffix = attrValues intermediate.suffix; };
}
```

Sure that's slow, but right now I don't even know if we have a use case for that interface.
