From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ledger: apple-silicon
Date: Tue, 26 Oct 2021 11:23:27 +0000
Message-ID: <142946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142946
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to use ledger on an apple silicon device, however it doesn't seem to be working.  Given the following input file:

```ledger
2021-09-24 Opening Balance
    Equity:Opening Balances                   £-10.00
    Assets:Current Assets:Joint Account       £10.00
```

The following error is obtained:

```
While parsing file "/Users/matthew/ledger/test.ledger", line 1:
Error: boost::bad_get: failed value get using boost::get
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write out `test.ledger` with the content above.
2. Run the command `ledger -f test.ledger`

### Expected behavior
The file should parse and I should be presented with ledger's REPL.

### Screenshots
N/a

### Additional context
  I've tried parsing the file on a nix x86_64 linux machine and the file parses successfully.  I've also installed `ledger` from `homebrew` and that version managed to parse the file successfully.

### Notify maintainers
@jwiegley

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.14`
 - channels(matthew): `"home-manager, nixpkgs-21.11pre304425.2030abed586"`
 - channels(root): `"home-manager, nixpkgs-21.11pre321137.8e1eab9eae4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142946
