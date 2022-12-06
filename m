From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Tue, 06 Dec 2022 21:41:26 +0000
Message-ID: <200718.rc1041487549@nixpkgs.nixlore.dev>
In-Reply-To: <200718.patch.2981d879c2b9@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev> <200718.patch.2981d879c2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#discussion_r1041487549
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,384 @@
> [...]
> +  - There can be multiple filesystem roots: `p == dirOf p` and `q == dirOf p` does not imply `p == q`
> +    - While there's only a single filesystem root in stable Nix, the [lazy trees PR](https://github.com/NixOS/nix/pull/6530) introduces [additional filesystem roots](https://github.com/NixOS/nix/pull/6530#discussion_r1041442173)
> +- `path + ("/" + string)` returns the path to the `string` subdirectory in `path`
> +  - If `string` contains no `/` characters, then `dirOf (path + ("/" + string)) == path`
> +  - If `string` contains no `/` characters, then `baseNameOf (path + ("/" + string)) == string`
> +- `path1 == path2` returns true only if `path1` points to the same filesystem path as `path2`
> +
> +Notably we do not make the assumption that we can turn paths into strings using `toString path`.

I updated the PR with such a `commonAncestry` function now (just picked @roberth's recent suggestion for now, I don't have a strong opinion on the name yet).

I also updated the PR to lay down the assumptions about the path type that the library is based on. Notably also including one small assumption which makes it harmonize with the eventual [lazy trees](https://github.com/NixOS/nix/pull/6530) PR.

As a next step I'll split this PR into smaller parts
