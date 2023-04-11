From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 11 Apr 2023 14:23:11 +0000
Message-ID: <210423.rc1162897589@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1159091016@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1159091016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1162897589
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -100,6 +103,54 @@ let
> [...]
> +        deconPath2 = deconstructPath path2;
> +      in
> +        assert assertMsg
> +        (deconPath1.root == deconPath2.root) ''
> +          ${context}: Filesystem roots must be the same for both paths, but paths with different roots were given:
> +              first argument: "${toString path1}" (root "${toString deconPath1.root}")
> +              second argument: "${toString path2}" (root "${toString deconPath2.root}")'';
> +        f deconPath1 deconPath2;

I don't necessarily agree that this function is a big problem, it removes the need for duplication between `hasPrefix` and `removePrefix` and strips these functions down to effectively do, which is kind of what functions are for, compare

```nix
{
  hasPrefix = withTwoDeconstructedPaths "lib.path.hasPrefix" (prefix: path:
    take (length prefix.components) path.components == prefix.components
  );
}
```

to

```nix
{
  hasPrefix =
    path1:
    assert assertMsg
      (isPath path1)
      "lib.path.hasPrefix: First argument is of type ${typeOf path1}, but a path was expected";
    let
      path1Deconstructed = deconstructPath path1;
    in
      path2:
      assert assertMsg
        (isPath path2)
        "lib.path.hasPrefix: Second argument is of type ${typeOf path2}, but a path was expected";
      let
        path2Deconstructed = deconstructPath path2;
      in
        assert assertMsg
        (path1Deconstructed.root == path2Deconstructed.root) ''
          lib.path.hasPrefix: Filesystem roots must be the same for both paths, but paths with different roots were given:
              first argument: "${toString path1}" (root "${toString path1Deconstructed.root}")
              second argument: "${toString path2}" (root "${toString path2Deconstructed.root}")'';
        take (length path1Deconstructed.components) path2Deconstructed.components == path1Deconstructed.components;
}
```

But I don't think this needs to be discussed at length, it's just an internal detail. I removed the function now, inlining it at both use sites.
