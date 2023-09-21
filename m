From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Thu, 21 Sep 2023 17:50:10 +0000
Message-ID: <256417.rc1333415730@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1333343580@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1333343580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1333415730
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -228,18 +233,114 @@ rec {
> [...]
> +          # TODO: Consider removing that information from the internal representation for performance.
> +          # The file types can still be printed by querying them only during tracing
> +          " (${tree})";
> +
> +      # Only for attribute set trees
> +      traceTreeAttrs = prevLine: indent: tree:
> +        # Make sure to print the previous line first.
> +        # Though foldl' should really be doing that by default, see https://github.com/NixOS/nix/pull/7158

I updated this PR to reference that PR instead ([diff](https://github.com/NixOS/nixpkgs/compare/ef36ede33420625b4d51faca36560bbd6aaffea9..ecbd9a6c41547499b0e32d62aa4281f376eb4cd1))
