From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromedriver hash is incorrect
Date: Mon, 07 Dec 2020 19:04:53 +0000
Message-ID: <106272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106272
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing the `chromedriver` package fails due to a hash mismatch:
```
$ nix-env -iA nixos.chromedriver
installing 'chromedriver-87.0.4280.88'
these derivations will be built:
  /nix/store/3qaakg47py0dq6pzvfjaakpbicm4nj1j-chromedriver_linux64.zip.drv
  /nix/store/q9zb853brn6djydv1bmjr9386j8iqp6p-chromedriver-87.0.4280.88.drv
building '/nix/store/3qaakg47py0dq6pzvfjaakpbicm4nj1j-chromedriver_linux64.zip.drv'...

trying https://chromedriver.storage.googleapis.com/87.0.4280.88/chromedriver_linux64.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 5978k  100 5978k    0     0  4083k      0  0:00:01  0:00:01 --:--:-- 4080k
hash mismatch in fixed-output derivation '/nix/store/xssshmydphnbbc2hc0r4gmn9ixsf3byx-chromedriver_linux64.zip':
  wanted: sha256:141mr2jiy3nslwd3s43m4i6plkv9wv5fgi78cn7mz0ac9x6fpcgx
  got:    sha256:11plh2hs2zpa14ymlbnj92pa58krl28yw4c0s55wk8qsxvzvl02m
cannot build derivation '/nix/store/q9zb853brn6djydv1bmjr9386j8iqp6p-chromedriver-87.0.4280.88.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q9zb853brn6djydv1bmjr9386j8iqp6p-chromedriver-87.0.4280.88.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. Simply run `nix-env -iA nixos.chromedriver`

**Expected behavior**
It should build and install successfully.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@cillianderoiste @marsam @primeos 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 21.03pre257339.83cbad92d73 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(sumner): `"home-manager"`
 - channels(root): `"nixos-21.03pre257339.83cbad92d73, nixpkgs-21.03pre251181.dd1b7e377f6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  chromedriver
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106272
