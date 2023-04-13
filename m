From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Thu, 13 Apr 2023 03:40:21 +0000
Message-ID: <211172.rc1164951978@nixpkgs.nixlore.dev>
In-Reply-To: <211172.rc1163925889@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.rc1163925889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1164951978
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -61,6 +61,16 @@ in
> [...]
> +    Given a directory and a regex, return a list of basenames of
> +    files in that directory which match the regex.
> +  */
> +  listFilesMatching = regex: dir:
> +    lib.lists.filter (x: x!=null)
> +      (lib.mapAttrsToList
> +        (k: _: if builtins.match regex k == null then null else k)
> +        (builtins.readDir dir));

> I think it would be cleaner to have a `pkgs/tools/package-management/nix/versions` directory where each entry corresponds to a version, then you don't need a regex filter and can just use `readDir`

I agree.  Done: e618baa4be9ea0fe1d2124300b6f42a54999b89c.

The original naming scheme came from [this request](https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1083375585).

I will update all of this to match RFC140 when it is finished and implemented.  However between now and then, having `pkgs/tools/package-management/nix/` package split up into file-per-version will save rebasing pain on every commit that touches this directory.

I assume RFC140's implementation will include something like (and more general than) the three `version_to_` helper functions, so those will go away.
