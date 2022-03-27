From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove Python2 dependencies from nixos/gnome
Date: Sun, 27 Mar 2022 05:38:25 +0000
Message-ID: <165868.c1079844705@nixpkgs.nixlore.dev>
In-Reply-To: <165868@nixpkgs.nixlore.dev>
References: <165868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165868#issuecomment-1079844705
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests do run for gnome-keyring with python3 but there is 1 test failure:

```
SKIP: test-import Bail out! Gck-FATAL-WARNING: couldn't close session properly: The module has not been initialized

(test-import:58691): Gck-WARNING **: 05:33:39.335: couldn't close session properly: The module has not been initialized
ERROR: test-import process failed: -5
gnome-keyring-daemon: no process capabilities, insecure memory might get used
[..]
============================================================================
Testsuite summary for gnome-keyring 40.0
============================================================================
# TOTAL: 642
# PASS:  630
# SKIP:  11
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 1
============================================================================
```

Attached is the complete log. (Built on a branch with staging-next, binutils-2.38 and gcc-11 as stdenv)
[gnome-keyring-test-run.log](https://github.com/NixOS/nixpkgs/files/8357031/gnome-keyring-test-run.log)
