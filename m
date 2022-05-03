From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Userfriendly test output
Date: Tue, 03 May 2022 15:03:29 +0000
Message-ID: <171404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171404
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be great to have userfriendly output when running tests. It can be like other unit testing tools.

Currently it looks like this:

```
$ nix-build nixpkgs/ -A seaweedfs.tests
this derivation will be built:
  /nix/store/nvx3bqa6c4rpvwzmv6a9l6j3xzpdv88m-seaweedfs-2.91-test-version.drv
this path will be fetched (13.78 MiB download, 65.64 MiB unpacked):
  /nix/store/fgvw6rrj3dl0sx4ylk5xnzgc3hbz31lf-seaweedfs-2.91
copying path '/nix/store/fgvw6rrj3dl0sx4ylk5xnzgc3hbz31lf-seaweedfs-2.91' from 'https://cache.nixos.org'...
building '/nix/store/nvx3bqa6c4rpvwzmv6a9l6j3xzpdv88m-seaweedfs-2.91-test-version.drv'...
version 30GB 2.91  linux amd64
/nix/store/9nbx3l7ancfpz25a53nfk62dr9cshn0w-seaweedfs-2.91-test-version
```

There is a lot of clutter and the information that i want is hidden (which tests was run) or not there (where the tests successful?).

It should look like this:

```
$ nix-build nixpkgs/ -A seaweedfs.tests
✔ seaweedfs-2.91-test-version
✘ seaweedfs-2.91-test-foo
   "foo" expected, got "bar"
✔ seaweedfs-2.91-test-bar

2 of 3 tests where successful.
```

✘ should be red
✔ should be green
there can be a yellow symbol for timeout or similar status where the test did not run for some reason

This is how a tool i made for my company looks like: https://raw.githubusercontent.com/davidak/test/master/demo.svg

Of course every output of Nix should look user friendly like this, so it does not scare users away.

Related:

- https://github.com/NixOS/nixpkgs/issues/156785

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171404
