From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Tue, 03 Oct 2023 00:07:17 +0000
Message-ID: <256417.rc1343271722@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1339097217@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1339097217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1343271722
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -278,4 +281,115 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +      trace: /home/user/src/myProject
> +      trace: - Makefile (regular)
> +      trace: - src (all files in directory)
> +      trace: - tests
> +      trace:   - run.sh (regular)
> +      null
> +  */
> +  trace =

Ah I see! The main use case for the current `trace` that I have is really the nix repl:

```
nix-repl> fileset.trace {} (union ./default.nix ./lib)
trace: /home/infinisil/src/nixpkgs
trace: - default.nix (regular)
trace: - lib (all files in directory)
«lambda @ /home/infinisil/src/nixpkgs/lib/fileset/default.nix:334:10»
```

Whereas for `traceVal`, it would try to evaluate the result, which is rather unsighty:
```
nix-repl> fileset.traceVal {} (union ./default.nix ./lib) 
trace: /home/infinisil/src/nixpkgs
trace: - default.nix (regular)
trace: - lib (all files in directory)
{ _internalBase = /home/infinisil/src/nixpkgs; _internalBaseComponents = [ ... ]; _internalBaseRoot = /; _internalTree = { ... }; _internalVersion = 2; _noEval = «error: error:
       … while calling the 'throw' builtin

         at /home/infinisil/src/nixpkgs/lib/fileset/internal.nix:117:17:

          116|       # It also allows evaluating it strictly up to this error, which could be useful
          117|       _noEval = throw ''
             |                 ^
          118|         lib.fileset: Directly evaluating a file set is not supported. Use `lib.fileset.toSource` to turn it into a usable source instead.'';

       error: lib.fileset: Directly evaluating a file set is not supported. Use `lib.fileset.toSource` to turn it into a usable source instead.»; _type = "fileset"; }
```

But perhaps this should be fixed in the nix repl by having support for some optional  attribute to use for pretty-printing values, e.g. `_nixReplShow = self: "..."`. Though we don't have that right now.

I do think the names should stay as they are though, because we also have `lib.debug.traceVal` and `builtins.trace` with matching semantics. And considering that, the current `fileset.trace` semantics is the only function that would fit into its name, might as well just have it. Furthermore, there's barely any cost to providing two trace variants, since almost all of their test cases are shared, and they use the same internal code.

I vote to keep it :)
