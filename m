From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Mon, 14 Nov 2022 19:39:46 +0000
Message-ID: <200718.c1314278648@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1314278648
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit for clarity: This comment is about whether Nix paths or strings should be used for a path library. It's not related to the above arguments about support for relative paths.

> Use Nix-provided paths first and foremost.

Here's some arguments against Nix paths (should be added to the document for sure):
- They get imported into the store when interpolated
  - Notably unfiltered, which is often not what is wanted
  - Only makes sense for eval-time paths, so the library would be problematic for buildtime/runtime paths
    - Poor error messages when accidentally using interpolation with buildtime/runtime paths (because they might not exist)
    - And if the path does exist there's no error, which is never intended for buildtime/runtime paths
      - Could even be a security problem with secrets being accidentally imported 
- They can't be used with paths containing string context, so any path referring to derivations
- They normalise `/foo/bar/../baz` to `/foo/baz`, which may be wrong when `bar` is a symlink
  - Additionally note that builtins accepting paths do resolve `..` correctly when passed strings
- They normalise away trailing `/`, which is not a problem in of itself, but when doing `/some/path + "/" + "foo"`, it turns to `/some/pathfoo`, which is not right

Here's the arguments I can think of _for_ Nix paths:
- Implement normalisation, so we don't have to (though it messes with `..`)
- It's faster than string processing, because it's builtin
