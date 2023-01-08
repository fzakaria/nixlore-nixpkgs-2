From: "t-chab" <t-chab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing dependencies for stylish package
Date: Sun, 08 Jan 2023 15:59:32 +0000
Message-ID: <209708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209708
X-GitHub-Login: t-chab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Package [styli.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/stylish/default.nix) is missing minimal dependencies : _util-linux_, _jq_, _wget_, _curl_, _feh_ and does not work if launched from a systemd unit.

### Steps To Reproduce

Steps to reproduce the behavior:

```bash
nix-shell --pure \
    -p stylish \
    -I nixpkgs=https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz \
    --run "styli.sh -b bg-fill -r 'wallpapers'"
```

Result : 

```bash
/nix/store/2pqnb4mk9fcpxq6qg4zh58hgcxjzh9xs-stylish-unstable-2022-12-05/bin/styli.sh: line 420: getopt: command not found
```


### Expected behavior

Background should be updated with an image downloaded from [wallpapers subbredit](https://reddit.com/r/wallpapers)

### Notify maintainers

@t-chab 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.1442.2dea8991d89`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(thomas): `"home-manager-22.11.tar.gz"`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209708
