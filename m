From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] logrotate service enhancements
Date: Fri, 11 Feb 2022 09:27:34 +0000
Message-ID: <159187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are quite a few independent changes here, if anything generates a lot of discussion I'll be happy to drop any single patch and split it into a different PR, but it's all related overall.

- #152223 added wtmp/btmp logrotate rules, but since the files belong with systemd the rule probably ought to be moved there.
- in #152223 we also talked about enabling logrotate by default: I think it makes sense, if some rules are enabled then we probably want the service to move. I've made the default value of logrotate.enable be true if any path is defined, so it's not needlessly enabled.
- while I'm at it I've copied the logrotate rule I use for nginx in services.nginx, that service creates logs and probably should take care of rotating them. Does this warrant a new option? it's always possible to disable the rule with `services.logrotate.paths."/var/log/nginx/*.log".enable = false` but that's more annoying to type than e.g. `services.nginx.rotateLogs = false` (if we add such a flag, I'd say we need to come up with a convention for other services to all use the same attribute, and also add it to systemd for wtmp/btmp -- I think it'd make sense and will be happy to gate this with a mkIf)
- I tried using `services.logrotate.extraConfig` but it appends lines, and global options only affect paths following them so options were ignored. I've moved extraConfig first, and ~made use of it instead of paths default extraConfig~ moved notifempty/missingok to be similar to it as I couldn't figure how to append lines by default (setting the default value would remove lines if set elsewhere, which isn't what the previous path extraConfig was doing).
- lastly I've added a simple test, mostly to make sure I didn't screw up the syntax of the enable statement and for manual testing, happy to remove it if it's not deemed useful. I know of `passthru.tests` for packages, is there an equivalent for nixos modules?

cc @ju1m @aanderse @ryantm who participated in previous logrotate PR
cc @Mic92 who last touched the nginx module

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/159187
base-commit: 7ff9c00c4be6a5869d059cdc9aea0df01efd9f8a
