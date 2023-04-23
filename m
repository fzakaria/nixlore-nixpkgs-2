From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Sun, 23 Apr 2023 14:27:07 +0000
Message-ID: <222981.rc1174591237@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1174591237
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +    _type = "fileset";
> +    inherit tree;
> +    # Computed attributes for caching purposes
> +    # The tree without any null's and empty attribute sets
> +    # Strict
> +    # TODO: Still needed?
> +    # FIXME: This makes equality comparison using `==` much more expensive, which would otherwise work without problems
> +    # No, `==` won't ever work well, because we have the recursive directory cutoff thing, so let's not worry about that, `==` is not supported, maybe we should set `_equalityAlwaysReturnsFalse = x: x` because functions always compare false

Perhaps better would be `_noEq = throw "filesets are not comparable";`, although that does defeat `deepSeq`. I'd prefer a dialect without broken equality over one with `deepSeq`.
