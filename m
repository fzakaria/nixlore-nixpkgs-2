From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Enable networkd by default
Date: Wed, 23 Nov 2022 09:37:05 +0000
Message-ID: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Enables networkd by default and adjusts docs and tests accordingly.

###### Things done

- [ ] Make sure all the tests still work
   - [ ] fix eval on containers-restart-networking
   - [ ] Fix tests known to be broken by this PR
      - [ ] all container tests
      - [x] quorum
      - [ ] initrd-network-ssh
      - [ ] mutableUsers
      - [ ] systemd-networkd-dhcpserver-static-leases
      - [ ] switchTest
      - [x] openssh (will be fixed in #263131)
      - [ ] nsd
      - [ ] xandikos
      - [x] knot
   - [ ] Work out which other tests break (the following are still unknown)
      - [ ] blocky
      - [ ] cage
      - [ ] cassandra_3_0
      - [ ] cassandra_3_11
      - [ ] containers-nested
      - [ ] engelsystem
      - [ ] enlightenment
      - [ ] geth
      - [ ] installed-tests.flatpak
      - [ ] kea
      - [ ] libvirtd
      - [ ] musescore
      - [ ] ndppd
      - [ ] plotinus
      - [ ] prosody
      - [ ] prosody-mysql
      - [ ] samba-wsdd
      - [ ] sourcehut
      - [ ] systemd-networkd-dhcpserver
      - [ ] systemd-networkd-ipv6-prefix-delegation
      - [ ] trafficserver
- [ ] Check for any `networking.*` options that are ignored when using networkd
- [ ] Talk about `useDHCP` and `anyInterface` some more -- do the defaults make sense?
- [ ] Check whether things make sense when networkmanager is also enabled
- [ ] Determine whether DNS server modules should warn when resolved is enabled, or even disable it themselves
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202488
base-commit: 1712fc4a50ea3f11a9e5cc84c611e65611059b12
