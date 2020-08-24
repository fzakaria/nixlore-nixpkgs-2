From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add basic support for the ESP32
Date: Mon, 24 Aug 2020 01:56:47 +0000
Message-ID: <96131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96131
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Created a basic cross-compilation toolchain for the ESP32 microcontroller.

To test, try running `flash.bash` after cloning https://github.com/taktoa/esp32-baremetal (assuming you have an ESP32 microcontroller connected on `/dev/ttyUSB0` and your current user is in the `dialout` group). Then do:
```
$ stty -F /dev/ttyUSB0 180:4:18b2:8a20:3:1c:7f:15:4:0:1:0:11:13:1a:0:12:f:17:16:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0:0
$ cat /dev/ttyUSB0
```
and you should see a spam of `"hello, world!"`.

I tested with the [SparkFun ESP32 Thing](https://www.sparkfun.com/products/13907), for other boards YMMV, though I don't know of any reason why it might not work.

CC: @Ericson2314 @cleverca22 @bgamari

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96131
base-commit: d38bdeb931ebc8f3ec09d8eb6baca7e00645cd92
