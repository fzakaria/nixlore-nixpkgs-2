From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 02:17:41 +0000
Message-ID: <222981.rc1230342998@nixpkgs.nixlore.dev>
In-Reply-To: <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.patch.f27d444fbcd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1230342998
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,993 @@
> [...]
> +    else if tree == "directory" then
> +      " (recursive directory)"
> +    else
> +      " (${tree})";
> +
> +  # Pretty-print all files included in the file set.
> +  # Type: (b -> String -> b) -> b -> Path -> FileSet -> b
> +  _prettyFoldl' = f: start: base: tree:

We discussed this. This is such a clever abuse of the language that I'm not even sure if tracing should be part of the interface. It is convenient though. Maybe we could do a follow-up PR to add tracing, but first factor out the specifics of tracing from the tree fold.
