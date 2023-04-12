From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Wed, 12 Apr 2023 10:13:46 +0000
Message-ID: <211172.rc1163925889@nixpkgs.nixlore.dev>
In-Reply-To: <211172.r1380989119@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.r1380989119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1163925889
X-GitHub-Login: infinisil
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

I'm not sure if this is a good function to introduce into `lib`. I think it would be cleaner to have a `pkgs/tools/package-management/nix/versions` directory where each entry corresponds to a version, then you don't need a regex filter and can just use `readDir`. Same for other packages if necessary.
