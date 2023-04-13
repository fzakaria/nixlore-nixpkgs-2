From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 13 Apr 2023 00:16:02 +0000
Message-ID: <222981.rc1164792883@nixpkgs.nixlore.dev>
In-Reply-To: <222981.r1382282463@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.r1382282463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1164792883
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +  */
> +  trace = null;
> +
> +  /*
> +  Create a file set containing all files tracked by a local git repository
> +
> +  Type:
> +    gitTracked :: Path -> FileSet

Essentially  a `fetchGit ./.`, but returning a file set, useful to `intersect` with to only include git-tracked files.

An alternative would be having users write

```nix
let
  # Necessary for fast evaluation
  predicate = fileIsGitTracked ./.;
in lib.fileset.fileFilter predicate ./src
```

But a `gitTracked` is simpler to use:

```nix
intersect (gitTracked ./.) ./src
```
