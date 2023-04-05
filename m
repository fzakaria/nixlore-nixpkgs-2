From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Wed, 05 Apr 2023 16:35:08 +0000
Message-ID: <224834.c1497793328@nixpkgs.nixlore.dev>
In-Reply-To: <224834@nixpkgs.nixlore.dev>
References: <224834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834#issuecomment-1497793328
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I don't want to go into for this PR, but maybe in the future: The semantics of `pathIsDirectory` and `pathIsRegularFile` are not obvious:
- They return `false` when the path doesn't exist, which is often not what you want.
- They always return `false` for symlinks without checking where the symlink points (it could point to a directory or a regular file)

We should consider having alternate functions with cleaner semantics in the future:
- `isDirectory :: Path -> Bool`: Returns `true` _iff_ the path is a directory, following symlinks. An error is thrown if the path doesn't exist.
- `isFile :: Path -> Bool`: Returns `true` _iff_ the path is a file, following symlinks. An error is thrown if the path doesn't exist.

These laws would then hold:
- If `isDirectory path` succeeds and is `true`, then `builtins.readDir path` succeeds
- If `isFile path` succeeds and is `true`, then `builtins.readFile path` succeeds
- `isDirectory path != isFile path`

Unfortunately the implementation of these functions would have to be a bit hacky (throwing for non-existent paths not implemented here):
```nix
{
  isDirectory = path: builtins.pathExists "${toString path}/";
  isFile = path: ! builtins.pathExists "${toString path}/";
}
```

This uses the fact that:
- `toString` can turn paths to strings, which would not be the case with [lazy trees](https://github.com/NixOS/nix/pull/6530), and would violate the minimal [assumptions of the path library](https://github.com/NixOS/nixpkgs/tree/master/lib/path)
- `builtins.pathExists` works not only on paths, but also on strings, with the important difference that strings aren't normalised, therefore keeping the trailing `/`

To implement these I'd propose adding more builtins, either:
- `builtins.readSymlink`: return the target of a symlink
- `builtins.isDirectory`: A builtin version of the above `isDirectory`
