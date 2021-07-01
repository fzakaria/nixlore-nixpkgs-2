From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubernetes.addons.dns: make corefile configurable
Date: Thu, 01 Jul 2021 13:53:36 +0000
Message-ID: <128886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128886
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the `services.kubernetes.addons.dns.corefile` configuration option to set the corefile for the coredns addon in kubernetes.

Note that the difference between `default` and `defaultText` is that `${cfg.clusterDomain}` is interpolated in the former, but escaped in the latter.  If we didn't specify `defaultText` like this, the documentation would get regenerated on every build because `clusterDomain` might have changed.

###### Motivation for this change

In my case, I've found that coredns' caching is problematic, so I want to turn it off.  With this change, I can just do (note the commented out "cache" line):
```
      services.kubernetes.addons.dns.corefile = ".:10053 {
        errors
        health :10054
        kubernetes cluster.local in-addr.arpa ip6.arpa {
          pods insecure
          fallthrough in-addr.arpa ip6.arpa
        }
        prometheus :10055
        forward . /etc/resolv.conf
        # cache 30
        loop
        reload
        loadbalance
      }";
```
More generally, this lets you do more interesting things with coredns, like adding custom hosts, or tweaking the way hosts are resolved.

###### Things done

I've run the `dns.nix` and `rbac.nix` kubernetes tests to make sure nothing is broken.  The tests still sometimes fail with "Error getting node", but that's nothing new.  I built the new documentation and checked that it looked good.

I'm also running this patch in my cluster and it does what it's supposed to.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128886
base-commit: 9e555289408f61be91f0250f7c84d808003e0504
