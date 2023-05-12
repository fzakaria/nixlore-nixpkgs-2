From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dovecot(v 2.3.20): flaky tests
Date: Fri, 12 May 2023 19:45:53 +0000
Message-ID: <231525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231525
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The dovecot has 3 flaky tests, that only sometimes fail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build dovecot. Note: I have to built it locally, due to **enabling its `withPgSQL`** option.
2. Get an error on failed tests:
```
long command ......................................................... : ok
CLIENT[1]: Panic: file test-smtp-server-errors.c: line 978 (test_long_auth_line_client_deinit): assertion failed: (ctx->replied)
CLIENT[2]: Panic: file test-smtp-server-errors.c: line 978 (test_long_auth_line_client_deinit): assertion failed: (ctx->replied)
CLIENT[2]: Error: Raw backtrace: ./test-smtp-server-errors(backtrace_append+0x42) [0x486fb2] -> ./test-smtp-server-errors(backtrace_get+0x1e) [0x4870ee] -> ./test-smtp-server-errors() [0>
CLIENT[1]: Error: Raw backtrace: ./test-smtp-server-errors(backtrace_append+0x42) [0x486fb2] -> ./test-smtp-server-errors(backtrace_get+0x1e) [0x4870ee] -> ./test-smtp-server-errors() [0>
long auth line: sub-process ended properly ........................... : FAILED
Warning: test: Sub-process forcibly terminated with signal 6
long auth line: sub-process ended properly ........................... : FAILED
Warning: test: Sub-process forcibly terminated with signal 6
long auth line ....................................................... : FAILED
long auth line (small i/o buffers) ................................... : ok
```
3. try to build it again, with the same error
4. repeat step 3
5. and at some point, dovecot successfully builds

### Expected behavior

The dovecot build either fails always, or never.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

#### withPgSQL Option

Might be relevant, although I doubt it (see further below), but I built dovecot with the `withPgSQL` option enabled.

#### Last PRs updating dovecot

There were two PRs for updating dovecot to the current version in nixpkgs-unstable: #207265 and  #207260. #207265 shows partially (not totally sure, might also be simply exactly) the same build error. In contrast, #207260 showed a successful build.

### Notify maintainers

@fpletz @globin @ajs124 @LeSuisse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/r117jrgb4nlfspk212gla8z5zgx45s22-nix-info
copying path '/nix/store/r117jrgb4nlfspk212gla8z5zgx45s22-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25-xanmod1, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231525
