From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Tue, 04 Apr 2023 07:48:56 +0000
Message-ID: <224611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Motivation: Support more possible configurations, specifically KRaft (and various migration modes) without having to bail out and write server.properties out by hand.

- [x] Introduce and migrate options to renderable `settings`
- [x] Drop default for apache-kafka user homedir which will become hard to keep sensible once log dirs are split into metadata and data log dirs.
- [x] Try to ensure users migrate safely with assertions and dropped default for log.dirs
- [x] Write release note
- [x] Rewrite NixOS test to support KRaft

Discussion points:

I wrote this module by converting our existing in-house clusters (we have both KRaft and zookeeper clusters) and trying to find a sensible set of options that works for both. While doing this, I needed config references across our deployments, which is why I chose `lazyAttrsOf`. I could have written out more options by hand, but frankly it seems completely arbitrary which options users might rely on references. Let me know if this is a poor choice.

I chose to "shoehorn" in a dropped default for logDirs. I found the existing default scary, and since users are presented with warnings/errors and hopefully a read of the release notes, now seems like a good time to make them actively deliberate their values.

I dropped the homedir for the apache-kafka users since, to my knowledge, it is never used, and the value choice of "first logdir" seems pretty arbitrary to me. /var/empty should be the new default, and it's readonly.

KRaft has some rather annoying requirements of "formatting" log dirs (provisioning certain metadata files) out-of-band of the server process so I've introduced regular NixOS options to support doing this automatically in `preStart`. I'm hoping to engage upstream to get rid of this requirement, which seems like a step in the wrong direction for Kafka, but here we are. See [KIP-785](https://cwiki.apache.org/confluence/display/KAFKA/KIP-785%3A+Automatic+storage+formatting) and related discussion.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224611
base-commit: eb746540a970e1fd1c45c92c75dbc87ffb77f3a1
