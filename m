From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etebase-server customIni option is broken
Date: Thu, 11 Feb 2021 23:50:14 +0000
Message-ID: <112834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112834
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
using the `services.etebase-server.customIni` option doesn't override the default config properly; rather, it just sets `ETEBASE_EASY_CONFIG_PATH` in the etebase-server.service unit file to the value of `customIni` verbatim.
**To Reproduce**
Steps to reproduce the behavior:
1. enable etebase-server and set customIni to anything
2. watch as the service file fails instantly

**Expected behavior**
etebase-server working;
more specifically:
for the contents of customIni to be added to a file in /nix/store and for ETEBASE_EASY_CONFIG_PATH to be set to the path of that file

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/12738442/107713622-a640e900-6c99-11eb-8647-2d4711b5b81e.png)
![image](https://user-images.githubusercontent.com/12738442/107713658-bf499a00-6c99-11eb-9396-ce3df7f41110.png)

**Additional context**

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.13, NixOS, 21.03.20210210.758b29b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre269213.3d5946bfbec, nixpkgs-21.03pre268853.d9c6f13e13f"`
 - channels(tatsuya): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112834
