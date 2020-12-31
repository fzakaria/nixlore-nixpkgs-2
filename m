From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.cfn-lint broken by New Year
Date: Thu, 31 Dec 2020 20:28:18 +0000
Message-ID: <108076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108076
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It looks like the existing python3{7,8,9}Packages.cfn-lint started to crash on hydra last night (https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.cfn-lint.x86_64-linux), which is blocking all of the downstream dependencies, so it might be a good idea to get this upgrade in.

Based on this bug report upstream, it may have something to do with the tests explicitly checking the date and the western new year today.

https://github.com/aws-cloudformation/cfn-python-lint/issues/1705

Quite a few python packages have indirect dependencies on this package since it's an indirect dependency of python3Packages.pandas.

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.14, NixOS, 20.09.2290.647cc06986c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2290.647cc06986c"`
 - channels(mcgibbon): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108076
