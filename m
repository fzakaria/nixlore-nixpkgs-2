From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd service execution environment lacks nix-shell
Date: Sun, 13 Jun 2021 01:12:59 +0000
Message-ID: <126723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126723
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm unable to use nix-shell shebang environments for a script being invoked from a systemd unit.

**To Reproduce**

Part of `/etc/nixos/configuration.nix`:
```
  systemd.services.test = {
    enable = true;
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      ExecStart = "/test.sh";
    };
  };
```
`/test.sh`:
```
#! /usr/bin/env nix-shell
#! nix-shell --pure -i bash -p rsync

echo "OK!!"
rsync --version
```
Upon rebuild, the unit is started and fails:
```
test.sh[28909]: /usr/bin/env: ‘nix-shell’: No such file or directory
```
If I modify the configuration to add `path = [ pkgs.nix ];` to the service configuration, `nix-shell` is found but another issue is found:
```
test.sh[31435]: error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:13
```
**Expected behavior**
I expected the systemd execution environment to have and be able to use `nix-shell`

**Additional context**

I'm able and would like to contribute a patch, but need confirmation and direction from someone more familiar with this. I think `pkgs.nix` should be included in the default PATH, and `NIX_PATH` provided (but I don't know where to get it).

**Notify maintainers**

@kirelagin  @mdlayher @flokli ?? (I looked for recent editors)

**Metadata**

root@pluto ~# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.804.5de44c15758 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.804.5de44c15758"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information: (I'm uncertain about this)
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126723
