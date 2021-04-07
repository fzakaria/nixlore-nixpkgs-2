From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?smartypants_source_doesn=E2=80=99t_download_any_more?=
Date: Wed, 07 Apr 2021 14:32:17 +0000
Message-ID: <118732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118732
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A pkgs.python3Packages.smartypants
```
depends on 
```
  src = fetchhg {
    url = "https://bitbucket.org/livibetter/smartypants.py";
    rev = "v${version}";
    sha256 = "1cmzz44d2hm6y8jj2xcq1wfr26760gi7iq92ha8xbhb1axzd7nq6";
  };
```
but that doesn’t download any more:
```
~/build/nixpkgs $ nix-build /nix/store/3wlzl4h3vqqkb5hvgzmbgqx0b5p9rinp-hg-archive.drv --substituters ''
these derivations will be built:
  /nix/store/3wlzl4h3vqqkb5hvgzmbgqx0b5p9rinp-hg-archive.drv
building '/nix/store/3wlzl4h3vqqkb5hvgzmbgqx0b5p9rinp-hg-archive.drv'...
getting https://bitbucket.org/livibetter/smartypants.py (v1.8.6) into /nix/store/cvxh8lbxs0v0q28amldxbmpaky87mnnl-hg-archive
warning: connection security to bitbucket.org is disabled per current settings; communication is susceptible to eavesdropping and tampering
abort: HTTP Error 404: Not Found
builder for '/nix/store/3wlzl4h3vqqkb5hvgzmbgqx0b5p9rinp-hg-archive.drv' failed with exit code 255
error: build of '/nix/store/3wlzl4h3vqqkb5hvgzmbgqx0b5p9rinp-hg-archive.drv' failed
```

@costrouc  maybe?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118732
