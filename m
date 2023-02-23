From: "aldafu" <aldafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Helix additional language config fails because it cannot write to nix store
Date: Thu, 23 Feb 2023 15:37:57 +0000
Message-ID: <217860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217860
X-GitHub-Login: aldafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Helix allows to have a local configuration that adds support for other languages that are then highlighted based on that custom language configuration, see here for details: https://docs.helix-editor.com/languages.html

Once configured it is needed to "fetch" and "build" this configuration by running helix. Helix will then try to create a directory and generate some files, but that fails since it is not allowed to write to root owned /nix/store.

The error message is:
```shell
» hx --grammar fetch
Fetching 1 grammars
1 grammars failed to fetch
	Failure 1/1: Could not create grammar directory "/nix/store/py9sm09af0bj67jlrnlz2jwcsgkl5qag-helix-22.12/lib/runtime/grammars/sources/<actual-languagename-here>"
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Write/have tree-sitter grammar for additional language
2. hx --grammar fetch

### Expected behavior
Helix should work for custom languages that are added in the local configuration and be able to "fetch" and "build" these.

### Additional context
Happy to provide if needed.

### Notify maintainers
@danth @yusdacra @mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.3.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(<user-redacted>): `"nixpkgs, nixpkgs-22.11-darwin-22.11-darwin"`
 - channels(root): `""`
 - nixpkgs: `/Users/<user-redacted>/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217860
