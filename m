From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tree-sitter: add `buildGrammar` to `passthru`
Date: Thu, 05 Jan 2023 19:01:07 +0000
Message-ID: <209198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209198
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg

`buildGrammar` is useful for building custom grammars.

Also, improve perf by moving `callPackage` out of the fn call.

Use more precise var name: `change` -> `build`.

#### Details

Check that this PR doesn't change build outputs:
```bash
nix-instantiate /path/to/nixpkgs -A tree-sitter.builtGrammars -A vimPlugins.nvim-treesitter.builtGrammars | sha256sum
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209198
base-commit: 138399d9b73fe071ebd726a83df59d5b15e30f63
