From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openjdk15-bootstrap: fix i686 build
Date: Fri, 23 Oct 2020 16:31:32 +0000
Message-ID: <101474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101474
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The following tests are currently blocked, because `openjdk14` fail to build on `i686-linux`:

- [nixos:trunk-combined:nixos.tests.ergo.i686-linux](https://hydra.nixos.org/build/128855029)
- [nixos:trunk-combined:nixos.tests.gerrit.i686-linux](https://hydra.nixos.org/build/128853674)
- [nixos:trunk-combined:nixos.tests.gocd-agent.i686-linux](https://hydra.nixos.org/build/128855473)
- [nixos:trunk-combined:nixos.tests.gocd-server.i686-linux](https://hydra.nixos.org/build/128852288)
- [nixos:trunk-combined:nixos.tests.jitsi-meet.i686-linux](https://hydra.nixos.org/build/128852253)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_0_10.i686-linux](https://hydra.nixos.org/build/128852975)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_0_11.i686-linux](https://hydra.nixos.org/build/128853587)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_0_9.i686-linux](https://hydra.nixos.org/build/128853286)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_1_0.i686-linux](https://hydra.nixos.org/build/128850699)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_1_1.i686-linux](https://hydra.nixos.org/build/128856593)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_2_0.i686-linux](https://hydra.nixos.org/build/128857326)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_2_1.i686-linux](https://hydra.nixos.org/build/128854790)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_2_2.i686-linux](https://hydra.nixos.org/build/128856945)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_2_3.i686-linux](https://hydra.nixos.org/build/128853597)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_2_4.i686-linux](https://hydra.nixos.org/build/128853212)
- [nixos:trunk-combined:nixos.tests.kafka.kafka_2_5.i686-linux](https://hydra.nixos.org/build/128854651)
- [nixos:trunk-combined:nixos.tests.metabase.i686-linux](https://hydra.nixos.org/build/128854095)
- [nixos:trunk-combined:nixos.tests.munin.i686-linux](https://hydra.nixos.org/build/128856804)
- [nixos:trunk-combined:nixos.tests.mxisd.i686-linux](https://hydra.nixos.org/build/128852713)
- [nixos:trunk-combined:nixos.tests.shattered-pixel-dungeon.i686-linux](https://hydra.nixos.org/build/128851026)
- [nixos:trunk-combined:nixos.tests.solr.i686-linux](https://hydra.nixos.org/build/128852677)
- [nixos:trunk-combined:nixos.tests.zookeeper.i686-linux](https://hydra.nixos.org/build/128851983)

This happens because of an incompatibility of older openjdk versions used during bootstrap with `gmumake-4.3` ( [upstream issue](https://bugs.openjdk.java.net/browse/JDK-8237879) ). Newer version of openjdk already include the used patch.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101474
base-commit: de121de16ef947bc8e8bfdaa37b5c6cc506050c6
