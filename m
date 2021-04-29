From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bind: refactor zones from a list to attrset
Date: Thu, 29 Apr 2021 15:56:39 +0000
Message-ID: <121172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121172
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Having `services.bind.zones` as a list instead of a attrset, means that it is hard to make any changes.
I have been using Nixus which does some fun DNS stuff here - https://github.com/Infinisil/nixus/blob/master/modules/dns.nix#L176-L184

Now if I want to add slaves to that, ie. `dk-hostmaster`, then I can't do that in any easy way.
This PR should clean that up!

I have tested it as good as I can.

Just an example, which is a very very very bad one, seeing as this could be a `let ... in ...`, but keep the Nixus example in mind instead (ie. think of it, as I am adding dk-hostmaster as a slave to my slave.dk demain).
```nix
{ config, pkgs, lib, ... }:

{
  services.bind = {
    extraConfig = ''
      acl dk-hostmaster {
        193.163.102.6;2a01:630::40:3:4:5:6;
      };
    '';
    zones = {
      "main" = {
        name = "mainsite.dk";
        master = true;
        file = config.services.bind.zones."slave.dk".file;
      };
      "slave.dk" = {
        slaves = [ "dk-hostmaster" ];
        file = /etc/something/something/zone.txt;
      };
    };
  };
}
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121172
base-commit: cc3609a59c16e4104c6cae987123885b57cd997c
