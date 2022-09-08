From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs-provided Fish shell breaks Fish's support for software distribution
Date: Thu, 08 Sep 2022 01:54:20 +0000
Message-ID: <190229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190229
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Our Fish has a Nix store path set as its sysconfig dir:

```
grahamc@hyperchicken ~ [121]> echo $__fish_sysconf_dir
/nix/store/l5kr8p1ijqa9l9lciv15hc370rnynsz5-fish-3.2.2/etc/fish
```

this directory has a config.fish which loads /etc/fish/config.fish. However, Fish has conf.d support to allow other vendors to ship snippets that also get loaded: https://fishshell.com/docs/current/language.html?highlight=__fish_sysconf_dir#configuration-files

Because we set the sysconf dir to the Nix store, this behavior is broken.

Furthermore, software may run fish to ask where its sysconf directory is, which is also broken since that location is read only:

```
[nix-shell:~]$ fish -c 'echo $__fish_sysconf_dir'
/nix/store/l5kr8p1ijqa9l9lciv15hc370rnynsz5-fish-3.2.2/etc/fish
```

I'm looking at supporting Fish in the Nix installer, and it appears that using a Nix-provided Fish shell breaks the Nix installation. The part about querying where the sysconf dir is especially painful, because basically every packaging for Fish on a Mac puts it somewhere else:

```
    "/etc/fish/conf.d/nix.fish" # standard $__fish_sysconf_dir
    "/usr/local/etc/fish/conf.d/nix.fish" # their installer .pkg for macos's $__fish_sysconf_dir
    "/opt/homebrew/etc/fish/conf.d/nix.fish" # homebrew's $__fish_sysconf_dir
    "/opt/local/etc/fish/conf.d/nix.fish" # macports' $__fish_sysconf_dir
```


### Expected behavior

Fish's conf.d support loads.

### Notify maintainers

@cole-h @rapenne-s @winterqt

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-21.05pre282015.a73020b2a15"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190229
