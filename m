From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wakeonlan perl exec format error on darwin
Date: Thu, 06 Apr 2023 17:26:52 +0000
Message-ID: <225024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225024
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `wakeonlan` on M1 MBP gets `exec format error`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#wakeonlan`
2. `wakeonlan`

```
chris.portela@mbp ~ % wakeonlan
zsh: /nix/store/a15y23s1dy8yi2m7c9b0pzns9886rvan-perl5.36.0-wakeonlan-0.42/bin/wakeonlan: bad interpreter: /nix/store/3w3wskm2bc00rs5md7wqqwpw2vx4516q-perl-5.36.0/bin/perl -w -I/nix/store/3w3wskm2bc00rs5md7wqqwpw2vx4516q-perl-5.36.0/: exec format error
```

### Expected behavior
Text documenting the command

### Additional Information
[It seems like a previous PR fixed this by making the shebang shorter on Darwin which also requires disabling checks on Darwin.](https://github.com/NixOS/nixpkgs/pull/216259)

### Notify maintainers
@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
chris.portela@mbp ~ % nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.4.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225024
