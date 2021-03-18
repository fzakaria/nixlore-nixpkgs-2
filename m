From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: cannot download certdata2pem.py from any mirror
Date: Thu, 18 Mar 2021 17:30:02 +0000
Message-ID: <116764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116764
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

It looks like the service is unavailable for https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py now.

Is there an alternative one?

```
> nix-env -iA nixpkgs.cacert
warning: unknown setting 'experimental-features'
installing 'nss-cacert-3.60'
these derivations will be built:
  /Users/Nasy/.nix/store/310l2h55qln0h6nsmv23az6f9lh373ly-certdata2pem.py.drv
  /Users/Nasy/.nix/store/rg7lbybh9c8l3sza8y8bvm6kg1g10pnb-nss-cacert-3.60.drv
building '/Users/Nasy/.nix/store/310l2h55qln0h6nsmv23az6f9lh373ly-certdata2pem.py.drv'...

trying https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 1 seconds. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 2 seconds. 2 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
Warning: Problem : HTTP error. Will retry in 4 seconds. 1 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 503
error: cannot download certdata2pem.py from any mirror
builder for '/Users/Nasy/.nix/store/310l2h55qln0h6nsmv23az6f9lh373ly-certdata2pem.py.drv' failed with exit code 1
cannot build derivation '/Users/Nasy/.nix/store/rg7lbybh9c8l3sza8y8bvm6kg1g10pnb-nss-cacert-3.60.drv': 1 dependencies couldn't be built
error: build of '/Users/Nasy/.nix/store/rg7lbybh9c8l3sza8y8bvm6kg1g10pnb-nss-cacert-3.60.drv' failed
```

```
nix-prefetch-url https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py
warning: unknown setting 'experimental-features'
warning: unable to download 'https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py': HTTP error 503; retrying in 290 ms
warning: unable to download 'https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py': HTTP error 503; retrying in 578 ms
warning: unable to download 'https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py': HTTP error 503; retrying in 1044 ms
warning: unable to download 'https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py': HTTP error 503; retrying in 2668 ms
[0.0 MiB DL]
error: unable to download 'https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py': HTTP error 503
```

**To Reproduce**
Steps to reproduce the behavior:
+ `nix-env -iA nixpkgs.cacert`
+ `nix-prefetch-url https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py`

**Expected behavior**

nixpkgs.cacert installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116764
