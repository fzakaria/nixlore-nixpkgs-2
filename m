From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.websocket-client: 1.2.2 -> 1.2.3
Date: Wed, 12 Jan 2022 09:05:02 +0000
Message-ID: <154720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154720
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update `websocket-client` to 1.2.3 to fix the error described in https://github.com/websocket-client/websocket-client/issues/769

Noticed the breakage when `jellyfin-mpv-shim` wasn't able to connect to my jellyfin server anymore:
```
[    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: Websocket url: wss://REDACTED/socket?api_key=REDACTED&device_id=REDACTED
[   DEBUG] urllib3.connectionpool: Starting new HTTPS connection (1): REDACTED:443
[   DEBUG] urllib3.connectionpool: https://REDACTED:443 "POST /Sessions/Capabilities/Full HTTP/1.1" 204 0
[    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: --->[ websocket ]
[   DEBUG] event_handler: Unhandled Event WebSocketConnect: None
[   ERROR] JELLYFIN.jellyfin_apiclient_python.ws_client: 'SSLDispatcher' object has no attribute 'read'
[   DEBUG] event_handler: Unhandled Event WebSocketError: 'SSLDispatcher' object has no attribute 'read'
[    INFO] JELLYFIN.jellyfin_apiclient_python.ws_client: ---<[ websocket ]
[    INFO] clients: No connection to server. Next try in 1 second(s)
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154720
base-commit: 77786dab73ef3cebb67e52993e6366f6f7f158d1
