From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.tree-sitter-langs: Python grammar uses incompatible ABI version
Date: Wed, 04 Jan 2023 23:37:25 +0000
Message-ID: <209114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209114
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to use elisp-tree-sitter in Python buffers fails with the following error:

```
Language’s ABI is too new: 14, (13 . 13), "/nix/store/y5yzbhx8k4c5svc86aq9mrmljqciijbj-emacs-tree-sitter-grammars/langs/bin/python.so"
```

### Steps To Reproduce
Steps to reproduce the behavior:

``` shell
nix-shell -I nixpkgs=. -p 'emacsWithPackages (ps: with ps; [ tree-sitter tree-sitter-langs ])' --run "emacs -Q"
```

Execute the elisp commands:

``` elisp
(require 'tree-sitter)
(require 'tree-sitter-langs)
```

Finally, open a Python buffer and do `M-x tree-sitter-hl-mode` to reproduce the above error.

### Expected behavior
elisp-tree-sitter should work in Python buffers. (This issue does not occur with Haskell or Nix buffers, for example).

### Additional context
The cause seems to be that the upstream https://github.com/tree-sitter/tree-sitter-python generated the parser using ABI version 14 (which is now the default, since https://github.com/tree-sitter/tree-sitter/commit/e2fe380a08408ff42eada21f8723f653e6da6606), but elisp-tree-sitter does not support this since it uses an [older tree-sitter version](https://github.com/emacs-tree-sitter/elisp-tree-sitter/blob/d3eab879e9b0ccc9582113d81a93ad06f3c6bfb1/core/Cargo.toml#L16).

I'm able to work around this with the following nixpkgs overlay:

``` nix
final: prev:
{
  tree-sitter-grammars = prev.tree-sitter-grammars // {
    tree-sitter-python = prev.tree-sitter-grammars.tree-sitter-python.overrideAttrs (_: {
      nativeBuildInputs = [ final.nodejs final.tree-sitter ];
      configurePhase = ''
        tree-sitter generate --abi 13 src/grammar.json
      '';
    });
  };
}
```

Related issue: https://github.com/emacs-tree-sitter/elisp-tree-sitter/issues/247

### Notify maintainers
@pimeys , @adisbladis 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.20230103.a9eedea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(matt): `""`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209114
