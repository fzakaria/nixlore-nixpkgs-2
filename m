From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.40 -> 0.41, iwd: 1.14 -> 1.15
Date: Sun, 13 Jun 2021 21:14:50 +0000
Message-ID: <126766.c860271081@nixpkgs.nixlore.dev>
In-Reply-To: <126766@nixpkgs.nixlore.dev>
References: <126766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126766#issuecomment-860271081
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the `ell` build fails like this:

```
ell> PASS: unit/test-dbus
ell> PASS: unit/test-dbus-properties
ell> ./build-aux/test-driver: line 109: 17142 Aborted                 (core dumped) "$@" > $log_file 2>&1
ell> FAIL: unit/test-dbus-message-fds
ell> PASS: unit/test-dbus-service
ell> PASS: unit/test-main
ell> PASS: unit/test-pbkdf2
ell> ================================
ell>    ell 0.41: ./test-suite.log
ell> ================================
ell> # TOTAL: 40
ell> # PASS:  39
ell> # SKIP:  0
ell> # XFAIL: 0
ell> # FAIL:  1
ell> # XPASS: 0
ell> # ERROR: 0
ell> .. contents:: :depth: 2
ell> FAIL: unit/test-dbus-message-fds
ell> ================================
ell> launching dbus-daemon
ell> dbus-daemon process 17146 created
ell> dbus-daemon[17146]: Failed to start message bus: Failed to bind socket "/tmp/ell-test-bus": Address already in use
ell> process 17146 terminated with status=256
ell> Disconnected from DBus
ell> FAIL unit/test-dbus-message-fds (exit status: 134)
ell> ============================================================================
ell> Testsuite summary for ell 0.41
ell> ============================================================================
ell> # TOTAL: 40
ell> # PASS:  39
ell> # SKIP:  0
ell> # XFAIL: 0
ell> # FAIL:  1
ell> # XPASS: 0
ell> # ERROR: 0
ell> ============================================================================
ell> See ./test-suite.log
ell> ============================================================================
ell> make[3]: *** [Makefile:2102: test-suite.log] Error 1
ell> make[2]: *** [Makefile:2210: check-TESTS] Error 2
ell> make[1]: *** [Makefile:2716: check-am] Error 2
ell> make: *** [Makefile:2718: check] Error 2
error: build of '/nix/store/k0zliww6ldxvl32b691wr0lwn5ryl6d2-ell-0.41.drv' on 'ssh-ng://builder-ng' failed: error: builder for '/nix/store/k0zliww6ldxvl32b691wr0lwn5ryl6d2-ell-0.41.drv' failed with exit code 2
error: builder for '/nix/store/k0zliww6ldxvl32b691wr0lwn5ryl6d2-ell-0.41.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/s8iww9545ndqxb0p0c33hkliplg7v8c0-iwd-1.15.drv' failed to build

```
