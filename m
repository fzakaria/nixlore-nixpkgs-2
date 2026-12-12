From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/networking: remove sleeps after stopping scripted virtual interfaces
Date: Sat, 12 Dec 2026 23:11:47 +0000
Message-ID: <601584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601584
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212231147.XuGW6ab3ji8IT28Gv4XypT_sZRbEvYFUvLw3b-Wibe4@z>

Remove the five `machine.sleep(10)` calls after the blocking `systemctl stop` calls in the scripted virtual interface cleanup subtests. All stop calls and assertions stay in place and in order.

Each stop hook completes before `systemctl stop` returns:

| Unit | Hook | Existing check |
| --- | --- | --- |
| `network-addresses-tap0` | `ExecStop` deletes the recorded addresses on tap0 | 192.168.1.1 is absent |
| `network-addresses-tun0` | `ExecStop` deletes the recorded addresses on tun0 | 192.168.1.2 is absent |
| `tap0-netdev` | `ExecStopPost` runs `ip link del dev tap0` | Final TUN/TAP list is empty |
| `tun0-netdev` | `ExecStopPost` runs `ip link del dev tun0` | Final TUN/TAP list is empty |
| `tun1-netdev` | `ExecStopPost` runs `ip link del dev tun1` | Final TUN/TAP list is empty |

In the patched VM log, systemd reported each unit stopped before its `systemctl stop` call returned. The log also shows both IPv4 and IPv6 addresses deleted. The address assertions cover IPv4.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]

Verified on x86_64-linux with forced rebuilds at base `99a61e6c29b3` and at this commit. Both runs passed.

```sh
nix build .#nixosTests.networking.scripted.virtual --no-link
timeout 95 nix build .#nixosTests.networking.scripted.virtual --offline --no-link --rebuild -L
```

| Measurement | Before | After |
| --- | ---: | ---: |
| Test interfaces' addresses clean up | 20.21s | 0.17s |
| Test interfaces clean up | 30.29s | 0.17s |
| Test script total | 59.45s | 9.13s |

59.45s -> 9.13s. 50.32s saved per run. No aarch64 run was made.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Assisted-by: AI agents (OpenAI Codex and Muse Ember, via OpenCode) · patch, VM tests, PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601584
base-commit: 31fb9454a28ce04a1617566de6e8ce5acd1816f0
