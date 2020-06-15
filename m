From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-luarocks-packages script changes fetch url
Date: Mon, 15 Jun 2020 20:49:01 +0000
Message-ID: <90532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90532
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I ran `update-luarocks-packages`, the `generated-packages` which previously has `fetchurl` set to `http://luarocks.org` is changed to `mirror://luarocks`. I don't know if this is an expected behaviour or not, in case it is I would like to be explained how can I contribute a luarocks package to nixpkgs.

Also the `luv` derivation stops working on my system.

**To Reproduce**
Steps to reproduce the behavior:
1. Add an entry to `maintainers/scripts/luarocks-packages.csv` (optional)
2. Run `maintainers/scripts/update-luarocks-packages pkgs/development/lua-modules/generated-packages.nix`

**Expected behavior**
The `generated-packages` diff shows a new derivation for the added entry and maybe some updated derivations for some other package.

**Actual behavior**
The `generated-packages` diff shows the new derivations, but show changes for all derivations. Mainly changes urls from `http://luarocks.org` to `mirror://luarocks` and license from a block to a one-liner.

**Notify maintainers**

@teto @Shados

**Metadata**
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.44, NixOS, 20.03.git.d4be3fdc80eM (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(pablo): `"home-manager-20.03"`
 - nixpkgs: `/home/pablo/code/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90532
