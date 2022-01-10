From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim setup broken on unstable
Date: Mon, 10 Jan 2022 16:23:11 +0000
Message-ID: <154299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154299
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I don't know what the actual problem is, I just know that 4f6d8095fd51954120a1d08ea5896fe42dc3923b was the last nixpkgs-unstable revision where my neovim setup successfully built.

Since then there were several changes to the neovim definition, discussion include but are not limited to:

* https://github.com/NixOS/nixpkgs/pull/124785
* https://discourse.nixos.org/t/cant-override-unstable-neovim-anymore/13322
* https://discourse.nixos.org/t/neovim-no-longer-uses-config-or-plugins/13399

Right now, with latest unstable (0ecf7d414811f831060cf55707c374d54fbb1dec), I get:

```
error: 'vimrcContent' at /var/src/nixpkgs-unstable/pkgs/misc/vim-plugins/vim-utils.nix:265:18 called with unexpected argument 'customRc', at /var/src/nixpkgs-unstable/pkgs/applications/editors/neovim/utils.nix:122:20
```

(using krops, hence the `/var/src` prefix here).

Can someone elaborate?


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.161, NixOS, 21.05.git.dde1557825c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(m): `""`
 - channels(root): `""`
 - nixpkgs: `/var/src/nixpkgs`

```

@teto @manveru @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154299
