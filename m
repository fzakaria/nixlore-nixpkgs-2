From: "zck" <zck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tree-sitter might need nodejs as a dependency?
Date: Sat, 14 Jan 2023 05:16:13 +0000
Message-ID: <210634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210634
X-GitHub-Login: zck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`tree-sitter generate` errors with `'Failed to run node`.

### Steps To Reproduce
In these steps, I'm following the instructions to create a parser [here](https://tree-sitter.github.io/tree-sitter/creating-parsers).
Steps to reproduce the behavior:
1. `mkdir tree-test; cd tree-test`
2. put this in `grammar.js`:
```
module.exports = grammar({
  name: 'my-grammar',

  rules: {
    // TODO: add the actual grammar rules
    source_file: $ => 'hello'
  }
});

```
3. `tree-sitter generate`.
You'll get this error:

```console
thread 'main' panicked at 'Failed to run `node`: Os { code: 2, kind: NotFound, message: "No such file or directory" }', cli/src/generate/mod.rs:176:10
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### Expected behavior
I expected the command to succeed.

### Additional context
This appears to be fixable by adding `nodejs`:

```console
~/code/tree-sitter-arc [00:12:15] 
❯ nix-shell -p nodejs

[nix-shell:~/code/tree-sitter-arc]$ ls
grammar.js

[nix-shell:~/code/tree-sitter-arc]$ tree-sitter generate

[nix-shell:~/code/tree-sitter-arc]$ ls
binding.gyp  bindings  Cargo.toml  grammar.js  package.json  src

```

### Notify maintainers
@Profpatsch 
@oxalica 


### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/af5cj5flawmadxfjnfmr5yjqgws4h8ny-nix-info
copying path '/nix/store/af5cj5flawmadxfjnfmr5yjqgws4h8ny-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.11 (Raccoon), 22.11.20221012.d0ac2be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(zck): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210634
