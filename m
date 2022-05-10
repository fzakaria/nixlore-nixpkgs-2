From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add new dependencies for SILE devel builds
Date: Tue, 10 May 2022 14:10:49 +0000
Message-ID: <172341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172341
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- luaPackages: add new packages cldr, fluent, and loadkit
- luaPackages: update (add cldr, fluent, loadkit; bump cassowary)

These new dependencies (and the cassowary bump) and needed by SILE devel builds. The upstream Nix Flake doesn't work because they are missing, and the stable packaging will need these on the next release.

Running:

```console
$ nix-shell maintainers/scripts/update-luarocks-shell.nix --run maintainers/scripts/update-luarocks-packages
```

...produces a lot more bumps and changes, many of which look good to me but many others look suspicious (https→http, etc.) so I excluded all the changes except the ones that are directly needed for SILE.

See also upstream issue: https://github.com/sile-typesetter/sile/issues/1388

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172341
base-commit: 7832347bc04fe6fa3c8f2b67ace8f395ba78a31f
