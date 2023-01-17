From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Tue, 17 Jan 2023 18:05:12 +0000
Message-ID: <209099.rc1072596560@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1068732115@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1068732115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1072596560
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    assert assertMsg
> +      # Fast in case all paths are valid
> +      (all (path: subpathInvalidReason path == null) paths)
> +      # Otherwise we take our time to gather more info for a better error message
> +      (let
> +        # Strictly go through each path, throwing on the first invalid one
> +        # Tracks the list index in the fold accumulator
> +        trigger = foldl' (i: path:

Some personal feedback: I think minor naming changes of internal variables is bikeshedding, and it's probably better to not give such feedback to both save me and you time :sweat_smile:
