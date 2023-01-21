From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant fails to build on NixOS x86_64
Date: Sat, 21 Jan 2023 17:16:35 +0000
Message-ID: <211153.c1399291886@nixpkgs.nixlore.dev>
In-Reply-To: <211153@nixpkgs.nixlore.dev>
References: <211153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211153#issuecomment-1399291886
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't say I understand the fix, but I cherry-picked 68f1182b659a8ea57c78d8e94d74f803065cac24 onto `nixos-unstable-small` and was able to build both `vagrant` and `bundix` after working around a seemingly unrelated `libuv` failure. https://github.com/NixOS/nixpkgs/compare/master...aij:nixpkgs:issue-211153-testing

It did take quite a while though, so I'll wait until it hits nixos-unstable-small before doing a full system build. I'm guessing CAS could have helped reduce the number of rebuild required quite a bit, since I don't expect the change would affect most packages.

FWIW, here are errors I get from building `libuv` (even without this patch). 

```
not ok 261 - tcp_bind6_error_addrinuse
# exit code 134
# Output from process `tcp_bind6_error_addrinuse`:
# Assertion failed in test/test-tcp-bind6-error.c on line 60: r == UV_EADDRINUSE
ok 262 - tcp_bind6_error_addrnotavail
ok 263 - tcp_bind6_error_fault
ok 264 - tcp_bind6_error_inval
ok 265 - tcp_bind6_localhost_ok
not ok 266 - tcp_bind_error_addrinuse_connect
# exit code 134
# Output from process `tcp_bind_error_addrinuse_connect`: (no output)
Output from process `tcp_bind_error_addrinuse_connect`:
# Assertion failed in test/test-tcp-bind-error.c on line 67: UV_EADDRINUSE == uv_tcp_getsockname(&conn, (struct sockaddr*) &addr, &addrlen)
not ok 267 - tcp_bind_error_addrinuse_listen
# exit code 134
# Output from process `tcp_bind_error_addrinuse_listen`:
# Assertion failed in test/test-tcp-bind-error.c on line 99: r == UV_EADDRINUSE
```

I'm sure it must be something specific to my setup / machine state since it obviously did build in Hydra, and on a different machine `nix-build . -A libuv --check` works too.
