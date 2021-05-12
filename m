From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /home user folder permissions are not correct after nixos-install
Date: Wed, 12 May 2021 21:14:00 +0000
Message-ID: <122774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122774
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Here is what an `ls -la` in the mnt/home folder delivers:
```
drwx------     narice    users 12 May 22:55  xxx
drwx------     xxx       users 12 May 22:55  narice
```
The first one it the owner and the second one is the name of the folder.
I thought it would be a good thing to open this issue as this could be rare
**To Reproduce**
Steps to reproduce the behavior:
I used a flake for this installation, here is the command I used:
```
sudo nixos-install --flake <path to the flake>#<hostname> --root <mount-point> --no-channel-copy --impure
```
The impure flag I think was necessary, else it was refusing to evaluate until the end:
```
NixOS error: access to path '/nix/store/nnj0sc87fycmcv97inqvdzl1ghr1gwkp-nmd' is forbidden in restricted mode
```
**Expected behavior**
The home folder of a user should be owned by the user

**Notify maintainers**

I don't really know who to ping for this issue :/

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 20.09.20210508.1b688ca (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(narice): `"nixpkgs-21.03pre269485.a58a0b5098f"`
 - channels(root): `"nixos-21.05pre283367.0a5f5bab0e0"`
 - nixpkgs: `/home/narice/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122774
