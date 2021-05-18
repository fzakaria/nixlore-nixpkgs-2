From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-shell -p bash` fails on missing outputs
Date: Tue, 18 May 2021 07:31:08 +0000
Message-ID: <123459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123459
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**

```
$ cat /home/wmertens/.nix-channels 
https://github.com/rycee/home-manager/archive/master.tar.gz home-manager
https://nixos.org/channels/nixpkgs-unstable nixpkgs

$ nix-channel --update
unpacking channels...

$ nix-shell -p bash 
error: derivation '/nix/store/yj69pii00fzamzhgs63c8cwgml50wl3z-bash-4.4-p23.drv' does not have wanted outputs 'dev,out'
```

**Additional context**

Last week this worked fine

**Notify maintainers**

@peti 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16, NixOS, 21.05pre287596.ae1c8ede09b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(wmertens): `"home-manager, nixpkgs-21.05pre289536.c58b97674b1, nix-ld"`
 - channels(root): `"nixos-21.05pre287596.ae1c8ede09b, nixos-hardware"`
 - nixpkgs: `/home/wmertens/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bash
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123459
