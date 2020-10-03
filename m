From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /config/users-groups: moving from `users...hashedPassword` to `passwordFile` breaks `/etc/shadow`
Date: Sat, 03 Oct 2020 00:39:43 +0000
Message-ID: <99433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99433
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In cleaning up my `configuration.nix` for upload to github, I switched from configuration
```
users = {
  mutableUsers = false;
  extraUsers.<userName> = {
    isNormalUser = true;
    hashedPassword = "<thehash>"
  }
};
```
to
```
users = {
  mutableUsers = false;
  extraUsers.<userName> = {
    isNormalUser = true;
    passwordFile = "/path/to/file/containing/the/hash"
  }
};
```
This broke `/etc/shadow` after `nixos-rebuild`, with the the hash appearing twice on the same line, and I was no longer able to log in as <userName>
```
<userName>:<theHash>:<theHash>:
```
I worked around this by deleting the <userName> entry in `/etc/shadow` and `nixos-rebuild`.

**Notify maintainers**
pinging everyone who contributed to nixos/modules/config/update-users-groups.pl
@edolstra
@ruediger
@matthewbauer
@Infinisil
@fpletz
@domenkozar
@cole-h
@bjornfor
@adisbladis

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 21.03pre244932.84d74ae9c9c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(jgillberg): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - channels(root): `"nixos-21.03pre244932.84d74ae9c9c, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
attribute:
  - users.extraUsers.<name>.hashedPassword
  - users.extraUsers.<name>.passwordFile
module:
  - users-groups
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99433
