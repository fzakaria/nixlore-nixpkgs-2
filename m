From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkRenamedOptionModule doesn't work in submodules
Date: Tue, 03 Jun 2025 12:53:35 +0000
Message-ID: <96006.c2935101404@nixpkgs.nixlore.dev>
In-Reply-To: <96006@nixpkgs.nixlore.dev>
References: <96006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96006#issuecomment-2935101404
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear, you _can_ use `mkRenamedOptionModule` (and its other `doRename`-based siblings) within a submodule.

However, for it to create the expected warnings you need to add a `warnings` option to the submodule and use it to propagate warnings to the "main" `warnings` option in the outer configuration. For example, we do this in nixvim [here](https://github.com/nix-community/nixvim/blob/9328f4437d5f788d1c066b274a0aea492dc5fde2/modules/lsp/servers/server-renames.nix) and [here](https://github.com/nix-community/nixvim/blob/9328f4437d5f788d1c066b274a0aea492dc5fde2/modules/lsp/servers/default.nix#L160-L161).

This was the motivation for [adding builtin `assertions` and `warnings` options](https://github.com/NixOS/nixpkgs/pull/97023), so that all module evals would have these options without needing to declare them in each submodule you want to declare warnings in.

---

`mkRenameOptionModule` also supports creating an alias from the "outer" configuration _into_ a submodule, so long as the submodule option supports _option declaration merging_; i.e. it isn't nested within a `listOf` or `attrsOf` type.

However, `mkRenameOptionModule` does not support creating a rename from within one submodule to another, or from within a submodule into the outer configuration.

This is difficult to achieve, because the submodule-type merges the option value as the inner configuration's `config`, meaning you lose access to the `options` metadata. You can inspect _some_ options metadata via `type.getSubOptions`, however this only evaluates the modules that are part of the submodule type itself, not the modules that come from option definitions.
