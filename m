From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Antora `site-generator` is missing
Date: Sat, 15 Jan 2022 13:38:31 +0000
Message-ID: <155113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155113
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to generate a site with antora, the following error message is displayed
```
FATAL (antora): Generator not found or failed to load. Try installing the '@antora/site-generator' package.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `antora <playbook file>`

### Expected behavior
Antora runs

### Additional context
The package `site-generator-default` has been named to `site-generator` (see https://gitlab.com/antora/antora/-/issues/886). I have fixed this problem locally by using node2nix on a package set depending only on `@antora/antora` and `@antora/site-generator` and using the build logic  at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/documentation/antora/default.nix to generate the package.

~My proposed fix is to rename `@antora/site-generator-default` to `@antora/site-generator` in both the antora file and https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages.json. Sadly, node2nix takes very long on the nixpkgs, so I am requesting assistance.~

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155113
