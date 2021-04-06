From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appgate-sdp: missing xdg-utils
Date: Tue, 06 Apr 2021 16:50:54 +0000
Message-ID: <118675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118675
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Signing using external provider is not able to open browser for SAML authentication.

**To Reproduce**
Steps to reproduce the behavior:
1. ./result/bin/appgate
2. with configured provider click on "sign in with provider"
3. observe the error

**Expected behavior**
Browser opens to sign in.

**Screenshots**
![](https://i.imgur.com/S2PXNSh.png)

**Additional context**
The strace output snippet:
```
41203 stat("/home/ymatsiuk/bin/xdg-open", 0x7f53d15cbc60) = -1 ENOENT (No such file or directory)
41203 lstat("/home/ymatsiuk/bin/xdg-open", 0x7f53d15cbc70) = -1 ENOENT (No such file or directory)
41203 stat("/run/wrappers/bin/xdg-open", 0x7f53d15cbc60) = -1 ENOENT (No such file or directory)
41203 lstat("/run/wrappers/bin/xdg-open", 0x7f53d15cbc70) = -1 ENOENT (No such file or directory)
41203 stat("/home/ymatsiuk/.nix-profile/bin/xdg-open", 0x7f53d15cbc60) = -1 ENOENT (No such file or directory)
41203 lstat("/home/ymatsiuk/.nix-profile/bin/xdg-open", 0x7f53d15cbc70) = -1 ENOENT (No such file or directory)
```

**Notify maintainers**
@ymatsiuk 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05pre281004.3d1a7716d7f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(ymatsiuk): `""`
 - channels(root): `"nixos-21.05pre281004.3d1a7716d7f, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: appgate-sdp
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118675
