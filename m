From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Tue, 03 Oct 2023 16:26:05 +0000
Message-ID: <256417.rc1344399160@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1344395058@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1344395058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1344399160
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -278,4 +281,115 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +      # "fileset" would be a better name, but that would clash with the argument name,
> +      # and we cannot change that because of https://github.com/nix-community/nixdoc/issues/76
> +      actualFileset = _coerce "lib.fileset.trace: second argument" fileset;
> +      # This is just one possible way to prepare a tree for tracing
> +      minimalTree = _normaliseTreeMinimal actualFileset._internalBase actualFileset._internalTree;
> +    in
> +    if config != { } then
> +      throw "lib.fileset.trace: The first argument must be { }. In the future this can allow configuration of the trace format."

Ohh that's a great suggestion. It annoyed me myself already when I forgot the `{}` argument.

It does explode the function space a bit, because you then have `trace`, `traceWith`, `traceVal` and `traceValWith`. I think that would be okay though.

I'll work towards this.
