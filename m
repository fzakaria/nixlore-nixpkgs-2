From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sun, 17 Mar 2024 00:00:41 +0000
Message-ID: <178717.rc1527363340@nixpkgs.nixlore.dev>
In-Reply-To: <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527363340
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -557,14 +557,18 @@ This creates a derivation with a directory structure like the following:
> [...]
>  ## `writeReferencesToFile` {#trivial-builder-writeReferencesToFile}
>  
> -Writes the closure of transitive dependencies to a file.
> +Deprecated. Use [`writeReferenceClosureToFile`](#trivial-builder-writeReferenceClosureToFile) instead.
> +
> +## `writeReferenceClosureToFile` {#trivial-builder-writeReferenceClosureToFile}
> +
> +Writes the closure of transitive dependencies of the given paths to a file.

Nit: to me this almost reads like we're given "paths" which are "paths to a file", rather than "we write to a file".

Just so I propose at least something: "given a list of store paths (???), writes the closure of their transitive dependencies to a file".
