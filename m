From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 20:33:59 +0000
Message-ID: <221229.rc1141151108@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1141011714@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1141011714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1141151108
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,261 @@
> [...]
> +  patches = [
> +    ./gl-fixup.patch
> +    ./no-update-check.patch
> +    # Upstreamed in https://github.com/ankitects/anki/pull/2446
> +    # We can drop these once we update to an anki version that includes them
> +    # already
> +    ./0001-Don-t-download-nodejs-if-NODE_BINARY-is-set.patch
> +    ./0002-Allow-setting-YARN_BINARY-for-the-build-system.patch

fetchpatch has an excludes argument that can be used to not apply the CONTRIBUTORS file:

```
## `fetchpatch` {#fetchpatch}

`fetchpatch` works very similarly to `fetchurl` with the same arguments expected. It expects patch files as a source and performs normalization on them before computing the checksum. For example, it will remove comments or other unstable parts that are sometimes added by version control systems and can change over time.

- `relative`: Similar to using `git-diff`'s `--relative` flag, only keep changes inside the specified directory, making paths relative to it.
- `stripLen`: Remove the first `stripLen` components of pathnames in the patch.
- `extraPrefix`: Prefix pathnames by this string.
- `excludes`: Exclude files matching these patterns (applies after the above arguments).
- `includes`: Include only files matching these patterns (applies after the above arguments).
- `revert`: Revert the patch.

Note that because the checksum is computed after applying these effects, using or modifying these arguments will have no effect unless the `hash` argument is changed as well.
```

But yes, I think keeping the files is just as good, that really doesn't matter :)
