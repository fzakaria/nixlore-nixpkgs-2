From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.removePrefix`: init
Date: Mon, 10 Jul 2023 19:27:06 +0000
Message-ID: <238013.rc1258764323@nixpkgs.nixlore.dev>
In-Reply-To: <238013.rc1232894060@nixpkgs.nixlore.dev>
References: <238013@nixpkgs.nixlore.dev> <238013.rc1232894060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238013#discussion_r1258764323
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +168,72 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    This is the same as `lib.path.hasPrefix`.
> +    If this is `false`, the other attributes will throw an error when evaluated.
> +
> +  - `components` (list of strings): The resulting path components after removing the prefix.
> +    If the first path is the same as the second path, this value is `[ ]`.
> +
> +  - `subpath` (string): The result as a normalised subpath string, see `lib.path.subpath.normalise`
> +    This is the same as `lib.path.subpath.join components`.

Fair enough, I now changed this function to return a subpath string. I also created https://github.com/NixOS/nixpkgs/pull/242695 to get the components of a subpath.
