From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Fri, 19 May 2023 15:44:42 +0000
Message-ID: <222981.rc1199110744@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174592312@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174592312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1199110744
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +        Create a file set containing all files tracked by a local git repository
> +
> +        TODO: Make this configurable, we might need it in the future
> +
> +        Type:
> +          gitTracked :: Path -> FileSet
> +        */
> +        gitTracked = path:

There's a clear separation between core functions and extra convenience functions. The current state of this PR is that _only_ core functions are in `lib.fileset`. However, I do think `lib.fileset` would also be the right place for convenience functions.

In any case `gitTracked` is removed entirely for now. It can't be implemented efficiently without something like https://github.com/NixOS/nix/pull/6530 or https://github.com/NixOS/nix/issues/2944
