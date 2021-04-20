From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql_12: python support missing
Date: Tue, 20 Apr 2021 09:21:13 +0000
Message-ID: <119931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119931
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Postgres already exists as a nix package (https://github.com/NixOS/nixpkgs/blob/39cce06a6bd8fb70a5bf5d64d2aaea954dab44b8/pkgs/servers/sql/postgresql/default.nix#L56) bundled with some packages (https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/sql/postgresql/packages.nix). 

Postgres itself has built-in support for Python, but it needs to be enabled during the build process (https://github.com/postgres/postgres/blob/7136bf34f28892362144ae2e350714836a5c0c0c/configure#L1558) via the `--with-python` configure flag.

The current implementation of postgres in nix does not enable python support, and it also doesn't seem to perform any detection whether python support should be offered. There is already some form of conditional feature support (for example via the `icuEnabled` attribute. It could be possible to add a `pythonEnabled` attribute that enables python. My knowledge of nix is clearly lacking in this regard, but I hope the idea makes sense. 

**To Reproduce**
Steps to reproduce the behavior:
1. Install `postgresql_12` via `nix-shell` then use `pg_ctl` to initialize and start a server instance
2. Use psql to enter the postgres instance
3. Execute 'create extension plpython3u;'

![plpython3u](https://user-images.githubusercontent.com/618853/115369555-86adcb80-a1c8-11eb-8229-817c9a142667.png)

**Expected behavior**
The ability to enable the plpython3u extension.

**Screenshots**

This is a screenshot of the current configureFlags of postgres (https://github.com/NixOS/nixpkgs/blob/39cce06a6bd8fb70a5bf5d64d2aaea954dab44b8/pkgs/servers/sql/postgresql/default.nix#L56). Somehow it should be possible to get `--with-python` into this list.

![configureFlags](https://user-images.githubusercontent.com/618853/115369841-cb396700-a1c8-11eb-8aa8-4415a86a2450.png)

**Additional context**

I am trying to get a nix-shell working that has a postgresql_12 with python support. I am not trying to get a working configuration in NixOS.

It should be possible to use `packageOverrides` to explicitly add support for plpython. I am still exploring this possibility. Others have done something similar for other postgres extensions (https://github.com/NixOS/nixpkgs/issues/38369). There is a nix pill that describes how to override packages here (https://nixos.org/guides/nix-pills/override-design-pattern.html#idm140737319871088) and here (https://nixos.org/guides/nix-pills/nixpkgs-overriding-packages.html). However, it looks like this can get complicated (https://stackoverflow.com/questions/41980840/how-to-customize-a-nixpkgs-package-configureflags). More examples of overriding can be found here: http://www.bnikolic.co.uk/nix-cheatsheet.html#orgb5bd923. Another approach for overriding packages is via overlays (https://nixos.wiki/wiki/Overlays). By including support for python in the derivation itself, it may be easier for new users to get started.

@bbigras attempted to add support for multicorn (https://github.com/NixOS/nixpkgs/pull/91510/files), which is implemented using python (https://multicorn.org/), but this doesn't use plpython3u, and is thus not directly related to this issue. Just mentioning it here for others that are trying to figure out how to get python in their database backend. 

 The author of the following article shows how to configure postgres using `withPackages`: https://wilspi.com/post/tech/nix-recipes/postgresql/:

```nix
let
 postgresql_12 = pkgs.postgresql_12.withPackages (p: [ p.postgis ]);
```

I can imagine a solution that may look like this: `pkgs.postgresql_12.withPackages (p: [ p.python3 ])`.

Another possibility, is to have something like `postgresql_12Full` (see [python38Full](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=python38Full) etc.).


**Notify maintainers**

@marsam Can you recommend a way to get plpython3u enabled in the nix build of postgres?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
nix-shell: 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-31-generic, Ubuntu, 20.04 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(vagrant): `"nixpkgs-21.05pre282880.5268ee2ebac"`
 - nixpkgs: `/home/vagrant/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119931
