From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Sun, 27 Dec 2020 23:52:26 +0000
Message-ID: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As seen in https://github.com/NixOS/nixpkgs/pull/107736 and previously @nima2007 's https://github.com/NixOS/nixpkgs/pull/107511 , the derivation tries to download a git repo that can't be unpacked on macOS because of the filenames in it. At least on APFS.

If you just try to build it, it leads to a hash mismatch:

```
trying https://github.com/scop/bash-completion/archive/2.11.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   126  100   126    0     0    281      0 --:--:-- --:--:-- --:--:--   281
100  349k    0  349k    0     0   258k      0 --:--:--  0:00:01 --:--:-- -5575
unpacking source archive /private/var/folders/1c/pv33w80d0_n7w14hwrj92p30000xbj/T/nix-build-source.drv-0/2.11.tar.gz
hash mismatch in fixed-output derivation '/opt/facebook/nix/store/mcll1q71rick2kpk0pldabmfby6c9jr6-source':
  wanted: sha256:0m3brd5jx7w07h8vxvvcmbyrlnadrx6hra3cvx6grzv6rin89liv
  got:    sha256:1kyj62wp4sd8629r1gx5ggnkkjfkwvggj98d6cwlx14y3iri0l87
```


**To Reproduce**
Either: try to manually built bash-completion on macOS without using binary caches
Or run "nix-prefetch-url --unpack https://github.com/scop/bash-completion/archive/2.11.zip"

On macOS the prefetch looks like this:

```
mseeger@mseeger-mbp ~ % nix-prefetch-url --unpack https://github.com/scop/bash-completion/archive/2.11.zip
unpacking...
[0.8 MiB DL]checkdir error:  cannot create /private/tmp/nix-48190-0/unpacked/bash-completion-2.11/test/fixtures/_filedir/a+?
                 Illegal byte sequence
                 unable to process bash-completion-2.11/test/fixtures/_filedir/a+?/.
checkdir error:  cannot create /private/tmp/nix-48190-0/unpacked/bash-completion-2.11/test/fixtures/_filedir/a+?
                 Illegal byte sequence
                 unable to process bash-completion-2.11/test/fixtures/_filedir/a+?/g.
error:  cannot create /private/tmp/nix-48190-0/unpacked/bash-completion-2.11/test/fixtures/_get_cword/+?+?+?+?-?
        Illegal byte sequence
replace /private/tmp/nix-48190-0/unpacked/bash-completion-2.11/test/fixtures/evince/.DVI.bz2? [y]es, [n]o, [A]ll, [N]one, [r]ename: 
```

On Linux it just works:

```
marc@thesilence:~> nix-prefetch-url --unpack https://github.com/scop/bash-completion/archive/2.11.zip
unpacking...
[0.8 MiB DL]
path is '/nix/store/ikhzx6piqwl5q1nrnk0drj8nlk46rpnr-2.11.zip'
0m3brd5jx7w07h8vxvvcmbyrlnadrx6hra3cvx6grzv6rin89liv
```

**Expected behavior**
Package can be built.

**Additional context**
APFS as the root filesystem, /nix is on a separate APFS filessytem

**Notify maintainers**

@peti @xfix 

**Metadata**
```
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/3i2rfbarnms7jrc6c38s2xc0lbbq1jc2-nix-info
  /nix/store/n31amcwkbk55q737qpsc1dgjw5gkjb8m-DarwinTools-1
copying path '/nix/store/n31amcwkbk55q737qpsc1dgjw5gkjb8m-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/3i2rfbarnms7jrc6c38s2xc0lbbq1jc2-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.9`
 - channels(mseeger): `"nixpkgs-21.03pre255633.c00959877fb"`
 - nixpkgs: `/Users/mseeger/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107768
