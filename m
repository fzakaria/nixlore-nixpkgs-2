From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: helix: unable to fetch / build custom tree-sitter grammars
Date: Wed, 29 Mar 2023 11:24:58 +0000
Message-ID: <223732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223732
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`tree-sitter` grammars are a bit of an odd beast. At runtime, they are very platform-specific `.so` (or `.dylib`) files, which is why the community seems to have settled on referring to source code of some javascript package, plus some c code, and compiling this every once in a while on the target machine running the editor.

Helix compiles most of its grammars [during build time](https://github.com/helix-editor/helix/blob/5b3dd6a678ba138ea21d7d5dd8d3c8a53c7a6d3b/helix-term/build.rs#L4), but also allows [custom grammars to be configured](https://github.com/helix-editor/helix/blob/5b3dd6a678ba138ea21d7d5dd8d3c8a53c7a6d3b/book/src/languages.md#tree-sitter-grammar-configuration). These configs point to checkouts of said node modules.

It ships some `hx --grammar fetch` and `hx --grammar build` (sub)commands, which theoretically would (re)build existing grammars (shouldn't be necessary in our case for the ones shipped with helix itself), but also include new ones manually added to `~/.config/helix/languages.toml`.

This currently fails:

```
Fetching 124 grammars
124 grammars failed to fetch
	Failure 1/124: Could not create grammar directory "/nix/store/yhb17fbjgsfp7mgvn5igxkz3fjayfinb-helix-22.12/lib/runtime/grammars/sources/awk"
	Failure 2/124: Could not create grammar directory "/nix/store/yhb17fbjgsfp7mgvn5igxkz3fjayfinb-helix-22.12/lib/runtime/grammars/sources/rust"
```

I'm not sure it's because we remove the grammars initially, or because the "upstream grammars" Helix itself is bundled with should be skipped (they can't change anyways, because their git rev is defined in the languages.toml of the source code we built helix with).
Maybe helix should only fetch/rebuild new ones in a local directory?

Another orthogonal thing would be to be able to point helix to a `.so`/`.dylib` file directly (even though it's platform-specific), rather than this compiling at runtime - but that'd be a feature request for helix, and I'm not sure it's a good idea.


### Steps To Reproduce
Steps to reproduce the behavior:
1. Add a new grammar section to your `~/.config/helix/languages.toml`, as described in https://docs.helix-editor.com/guides/adding_languages.html#adding-languages
2. Run `hx --grammar fetch`
3. Observe the build errors

### Expected behavior
I'd expect helix to fetch (and later compile) the added grammar.

### Notify maintainers

@danth @yusdacra 

Also cc @the-mikedavis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223732
