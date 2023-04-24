From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Mon, 24 Apr 2023 18:28:22 +0000
Message-ID: <222981.rc1175646602@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174592312@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174592312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1175646602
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

Sounds good, I wasn't sure if it could be implemented without having access to internals, but I figured out it's actually pretty easy using a file filter (currently called `matching`) with a predicate that checks whether the file is in the imported store path.
