From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zstd: 1.5.0 can't compile on macOS
Date: Fri, 23 Jul 2021 23:09:48 +0000
Message-ID: <131288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131288
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The tests for zstd 1.5.0 (in 21.05 and unstable) seem to fail when building on macOS. I think the problem was this upstream commit:

https://github.com/facebook/zstd/commit/018ed6552a3ce4079e19085a0f8dc05f8b6d145a#diff-42536bf464c71391b206ee443025608ed6bbd0d083d554e985cbd51a3f0e0543

When I run "nix-build default.nix -A zstd" it builds correctly but then fails the tests with:

```
===>  zstd created file permissions tests


stat: cannot read file system information for '%Lp': No such file or directory


0% tests passed, 1 tests failed out of 1

Label Time Summary:
Medium    =   2.09 sec*proc (1 test)

Total Test time (real) =   2.10 sec

The following tests FAILED:
          4 - playTests (Failed)
```

At least in my case, it seems to invoke 'stat' from nix rather than the system one. Apparently the system one accepts %Lp as a format string:

```
mseeger@mseeger-mbp ~ % which -a stat
/Users/mseeger/.nix-profile/bin/stat
/usr/bin/stat
mseeger@mseeger-mbp ~ % stat -f %Lp
stat: cannot read file system information for '%Lp': No such file or directory
mseeger@mseeger-mbp ~ % stat -f %Lp new.txt      
stat: cannot read file system information for '%Lp': No such file or directory
  File: "new.txt"
    ID: 10000040000001a Namelen: ?       Type: apfs
Block size: 4096       Fundamental block size: 4096
Blocks: Total: 122061322  Free: 33402407   Available: 27287120
Inodes: Total: 4882452880 Free: 4880088213
mseeger@mseeger-mbp ~ % /usr/bin/stat -f %Lp new.txt
644
```

### Notify maintainers

@orivej

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131288
