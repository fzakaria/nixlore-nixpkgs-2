From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium headless / chromedriver (Selenium) does not work inside nix sandbox
Date: Mon, 30 Aug 2021 17:18:36 +0000
Message-ID: <136207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136207
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit:** Workaround in https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-908637738.

---

Running
```sh
chromium-browser --headless --no-sandbox --disable-gpu --screenshot "https://github.com"
```
(or any other use of headless Chromium for the purpose of Selenium / `chromedriver` headless testing) *does not work in the Nix build sandbox*.

This makes it impossible to package software that does Selenium or similar tests in their test suites.

This is even though Chromium's sandbox is disabled with `--no-sandbox`. It works fine when run outside the Nix build sandbox.

This issue is to figure out how that can be fixed.

---

@NorfairKing and I have tested it only on top of NixOS 20.09 and 21.05. Minimal repro `test.nix`:
```nix
let
  pkgs = import <nixpkgs> {};
in
  pkgs.runCommand "chromium-headless-invocation" {} ''
    ${pkgs.chromium}/bin/chromium-browser --headless --no-sandbox --disable-gpu --screenshot "https://github.com"
  ''
```
(Obvious from the sandbox `https://github.com` cannot be reached, but this URL is just an arbitrary example, it fails also for localhost.)

It always errors, but the error message output is nondeterministic: sometimes the error
```
[0100/000000.301456:ERROR:zygote_linux.cc(608)] Zygote could not fork: process_type gpu-process numfds 3 child_pid -1
```
(which we believe to be the key error) is there, sometimes not:
```
$ nix-build test.nix
these derivations will be built:
  /nix/store/1rzah3a68akgwcw0k9irr8nbgf9rhxyr-chromium-headless-invocation.drv
building '/nix/store/1rzah3a68akgwcw0k9irr8nbgf9rhxyr-chromium-headless-invocation.drv'...
Fontconfig error: Cannot load default config file: No such file: (null)
[0830/171215.175304:ERROR:bus.cc(393)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[0830/171215.175789:WARNING:headless_browser_main_parts.cc(106)] Cannot create Pref Service with no user data dir.
/build/.attr-0: line 1:     6 Trace/breakpoint trap   (core dumped) /nix/store/73q3z4039cqip8zsrsi43inaw56fvk8f-chromium-91.0.4472.164/bin/chromium-browser --headless --no-sandbox --disable-gpu --screenshot "https://github.com"
builder for '/nix/store/1rzah3a68akgwcw0k9irr8nbgf9rhxyr-chromium-headless-invocation.drv' failed with exit code 133
error: build of '/nix/store/1rzah3a68akgwcw0k9irr8nbgf9rhxyr-chromium-headless-invocation.drv' failed
```
```
$ nix-build test.nix
these derivations will be built:
  /nix/store/1rzah3a68akgwcw0k9irr8nbgf9rhxyr-chromium-headless-invocation.drv
building '/nix/store/1rzah3a68akgwcw0k9irr8nbgf9rhxyr-chromium-headless-invocation.drv'...
Fontconfig error: Cannot load default config file: No such file: (null)
[0830/171218.212738:ERROR:bus.cc(393)] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
[0830/171218.213202:WARNING:headless_browser_main_parts.cc(106)] Cannot create Pref Service with no user data dir.
[0100/000000.301456:ERROR:zygote_linux.cc(608)] Zygote could not fork: process_type gpu-process numfds 3 child_pid -1
[0100/000000.301627:ERROR:zygote_linux.cc(640)] write: Broken pipe (32)
/build/.attr-0: line 1:     6 Trace/breakpoint trap   (core dumped) /nix/store/73q3z4039cqip8zsrsi43inaw56fvk8f-chromium-91.0.4472.164/bin/chromium-browser --headless --no-sandbox --disable-gpu --screenshot "https://github.com"
builder for '/nix/store/1rzah3a68akgwcw0k9irr8nbgf9rhxyr-chromium-headless-invocation.drv' failed with exit code 133
error: build of '/nix/store/1rzah3a68akgwcw0k9irr8nbgf9rhxyr-chromium-headless-invocation.drv' failed
```
---

CC @primeos @vcunat who helped a bit on Matrix with this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136207
