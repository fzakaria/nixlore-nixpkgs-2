From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Tue, 03 Oct 2023 16:22:59 +0000
Message-ID: <256417.rc1344395058@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.704452f29cc6@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.704452f29cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1344395058
X-GitHub-Login: roberth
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

In this case, wouldn't it make more sense to go for the `foo`/`fooWith` pattern?
I find it hard to imagine a use case for parameters, whereas `filesets.trace myset` is going to annoy everyone, because they know `lib.trace`.
