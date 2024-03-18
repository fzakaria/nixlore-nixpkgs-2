From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Mon, 18 Mar 2024 12:34:08 +0000
Message-ID: <178717.rc1528455120@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1528381245@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1528381245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1528455120
X-GitHub-Login: fricklerhandwerk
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

```suggestion
Given a list of [store paths](https://nixos.org/manual/nix/stable/glossary#gloss-store-path) (or string-like expressions coercible to store paths), write their collective [closure](https://nixos.org/manual/nix/stable/glossary#gloss-closure) to a text file.
```
I (strongly) recommend using imperative in reference documentation, primarily for brevity. "Do this, do that."

@SomeoneSerge the original structure was actually better because the prose matches the functional interface: given \<input\> make \<output\>.

@ShamrockLee [to combine](https://en.wiktionary.org/wiki/combine#Etymology) means "to put together two things". Since the input is a list, the word should be along the lines of [to compose](https://en.wiktionary.org/wiki/compose#Etymology) or [to collect](https://en.wiktionary.org/wiki/collect#Etymology_1).

PS: Listen to [Rich Hickey](https://www.youtube.com/watch?v=-6BsiVyC1kM), use dictionaries. We're knowledge workers, language is computation and vice versa.
