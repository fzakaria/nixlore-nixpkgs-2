From: "nuttycom" <nuttycom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim install fails on OSX due to path write failure
Date: Mon, 22 Aug 2022 18:07:09 +0000
Message-ID: <187908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187908
X-GitHub-Login: nuttycom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA neovim`
```
building '/nix/store/nwsg0p3d5b17y6axx9b6y6pd12m5fn0l-neovim-0.7.0.drv'...
Generating remote plugin manifest
mkdir: cannot create directory '/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9': Read-only file system
builder for '/nix/store/nwsg0p3d5b17y6axx9b6y6pd12m5fn0l-neovim-0.7.0.drv' failed with exit code 1
```

### Additional context
It appears that the nix build is attempting to write to the root, which is unsupported on OSX?

### Notify maintainers
@jlesquembre

### Metadata
```console
nuttycom@lights:~/.config/nixpkgs (osx *+)λ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/alffiy5zms65pl35zkgzyw26kz6bmyjv-DarwinTools-1
  /nix/store/v8m58j7l2sz816gyg06h449cbc5yzpi6-nix-info
copying path '/nix/store/alffiy5zms65pl35zkgzyw26kz6bmyjv-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/v8m58j7l2sz816gyg06h449cbc5yzpi6-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(nuttycom): `"nixpkgs-20.03pre206786.62ef779f2a5"`
 - nixpkgs: `/Users/nuttycom/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187908
