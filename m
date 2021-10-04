From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jitsi-meet: add caddy reverse proxy option
Date: Mon, 04 Oct 2021 15:34:38 +0000
Message-ID: <140495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140495
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

adds another way to expose jitsi-meet (through caddy).

This has been tested on linux and is 90% ready.
I'm using the following configuration
```
    enable = true;
    hostName = "meet.union.rocks";
    config = {
      # use P2P for two-person chats, same settings as meet.jit.si
      p2p = {
        enabled = true;
        disableH264 = true;
        useStunTurn = true;
      };
    };
    nginx.enable = false;
    caddy.enable = true;
```
I'm still getting some errors, so I'm guessing I must be missing come configurations.

the errors I'm getting are the following
```
2021-10-04T15:06:53.017Z [modules/xmpp/strophe.jingle.js] <getStunAndTurnCredentials/</<>:  is mod_turncredentials or similar installed and configured?
```
and
```
2021-10-04T15:06:54.264Z [modules/xmpp/ChatRoom.js] <discoRoomInfo/<>:  No meeting ID from backend
```
happy to add documentation if I ever figure it out.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140495
base-commit: 073fe478e1ba748731d537bd38eac0969f503143
