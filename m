From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Wed, 20 Jan 2021 18:09:38 +0000
Message-ID: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #51258

make `conntrack` work: `rpfilter` must be in the `mangle` table, after the `conntrack` stage

see [the netfilter flowchart](https://upload.wikimedia.org/wikipedia/commons/3/37/Netfilter-packet-flow.svg): input path, network layer
```
--> raw.prerouting --> conntrack --> mangle.prerouting -->
```
###### Motivation for this change

this patch is needed to make VPN work (wireguard protocol, configured with `wg-quick`, but probably also with openvpn protocol)
otherwise the VPN server is not reachable (response packets are dropped)

workarounds:
* run `ip route add $vpn_server_ip via $local_gateway_ip`, for example `ip route add 1.2.3.4 via 192.168.0.1`. this works, because this explcit route has a higher priority in the `wg-quick` routing config, so the return-path is found correctly
* in `configuration.nix` set `networking.firewall.checkReversePath = false;` to disable `rpfilter` completely (security risk!)

not tested yet, `nixos-rebuild switch` fails to compile (for other reasons than this patch)

thanks to `another` from `#wireguard` at `freenode.net` for finding the bug

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110197
base-commit: 0c7a6a0832b9531217d724a60ddd4377e841d68d
