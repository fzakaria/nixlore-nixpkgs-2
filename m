From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Mon, 18 Mar 2024 11:50:47 +0000
Message-ID: <178717.rc1528400449@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1528381245@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1528381245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1528400449
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -557,14 +557,18 @@ This creates a derivation with a directory structure like the following:
> [...]
>  
> -Writes the closure of transitive dependencies to a file.
> +Deprecated. Use [`writeClosure`](#trivial-builder-writeClosure) instead.
>  
> -This produces the equivalent of `nix-store -q --requisites`.
> +## `writeClosure` {#trivial-builder-writeClosure}
> +
> +Given a list of [store paths](https://nixos.org/manual/nix/stable/glossary#gloss-store-path) (or string-like expressions coercible to store paths), it writes the combined [closure](https://nixos.org/manual/nix/stable/glossary#gloss-closure) of them to a text file.

Thank you for helping!

"References of all store paths in the closure" is equivalent to "the closure". I think it might be confusing to mention "reference" here, since it has been explicitly defined as the direct references in the glossary.
