From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing vim plugins results in vim not reading the default configuration file
Date: Sun, 12 Jun 2022 08:09:02 +0000
Message-ID: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

By default, neovim reads its configuration from `$XDG_CONFIG_HOME/nvim/init.lua`.

When instaling any plugins, this behaviour is overridden, and neovim does not read the default configuration.

Installing plugins for neovim merely implies putting them in `{runtimepath}/pack/*/start/{name}`. There's no reason to tamper with how the configuration is loaded unless explicitly specified.

### Steps To Reproduce

```nix
pkgs.neovim.override {
  configure = {
    packages.plugins = with pkgs.vimPlugins; {
      start = [
        nvim-cmp
      ];
      opt = [ ];
    };
  };
}

```

### Expected behavior

The default configuration file should be loaded unless **explicitly** specified otherwise.

### Notify maintainers

@manveru @rvolosatovs @ma27

### Metadata

```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/b6h515x8rgk3bph6mydhbfl4pmgwjhhc-nix-info
copying path '/nix/store/b6h515x8rgk3bph6mydhbfl4pmgwjhhc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.2-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(hugo): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/hugo/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177375
