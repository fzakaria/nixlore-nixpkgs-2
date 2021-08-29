From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddcutil gnome extension hard codes ddcutil path
Date: Sun, 29 Aug 2021 18:39:29 +0000
Message-ID: <136111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136111
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ddcutil` has a gnome extension which uses `/usr/bin/ddcutil` instead of the path of the `ddcutil` package.

Because it can't find the binary it simply says "Initializing" forever. And there is no built-in way to tell it to use another path.

### Steps To Reproduce
1. Install `ddcutil` and `gnomeExtensions.brightness-control-using-ddcutil`
2. Restart Gnome 3; Enable the ddcutil extenstion in Gnome

### Expected behavior
Ability to control monitor brightness and etc.

### Screenshots
![image](https://user-images.githubusercontent.com/505649/131261577-c1ec0298-91e1-4082-8357-16c15c7af851.png)

### Additional context
- [This is the line where they made the const variable](https://github.com/daitj/gnome-display-brightness-ddcutil/blob/74dcec567969088a67752d244a4d2aa32946f35f/display-brightness-ddcutil%40themightydeity.github.com/extension.js#L64)

### Notify maintainers
@piegamesde 

### Metadata

```console
[cmp@cp-hermes:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.05.2717.bc1a0f56812 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(cmp): `"home-manager-21.05, nixpkgs-unstable-21.11pre311289.503209808cd"`
 - channels(root): `"nixos-21.05.2717.bc1a0f56812"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - gnomeExtensions.brightness-control-using-ddcutil
# a list of nixos modules affected by the problem
module:
  - gnomeExtensions.brightness-control-using-ddcutil
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136111
