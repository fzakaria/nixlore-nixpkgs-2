From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] nixos/networkd: Set Gateway= in [Network] section instead of [Route]
Date: Tue, 21 Jul 2020 11:42:48 +0000
Message-ID: <93589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93589
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

On any NixOS system I've used with `networking.useNetworkd` enabled, I've never been able to set gateways without manually adding the route in `systemd.network.networks."40-eth0".routes`. However, `nixos/modules/tasks/network-interfaces-systemd.nix` does seem to try to read the values of `network.defaultGateway{,6}.address` and add them to the network definition. The way it does it, you end up with a section like this in your network definition:
```
[Route]
Gateway=192.168.0.1
Gateway=dead:beef::1
GatewayOnLink=false
```
I'm not sure if this is expected to work or not, but in my experience, it doesn't. This PR changes it so that you end up with this instead, with separate sections for the IPv4 and IPv6 gateways:
```
[Route]
Gateway=192.168.0.1
GatewayOnLink=false

[Route]
Gateway=dead:beef::1
GatewayOnLink=false
```
This works for me.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93589
base-commit: ae989d172c4fb1e1baf72623364b566b3a3a7d64
