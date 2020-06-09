From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hostapd: apply patches for CVE-2020-12695
Date: Tue, 09 Jun 2020 12:59:20 +0000
Message-ID: <89919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89919
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://w1.fi/security/2020-1/upnp-subscribe-misbehavior-wps-ap.txt

Fixes: CVE-2020-12695

> Vulnerable versions/configurations
>
> All hostapd versions with WPS AP support with UPnP enabled in the build
> parameters (CONFIG_WPS_UPNP=y) and in the runtime configuration
> (upnp_iface).
>

We don't enable `CONFIG_WPS_UPNP` and it's not enabled in hostapds `defconfig`, so an enduser would need to overwrite `extraConfig` to enable it for exposure first.

> Possible mitigation steps
>
> - Disable WPS UPnP support in the hostapd runtime configuration by
>   removing the upnp_iface parameter.
>
> - Merge the following commits to hostapd and rebuild:
>
>   For CVE-2020-12695:
>   WPS UPnP: Do not allow event subscriptions with URLs to other networks
>   For the other issues:
>   WPS UPnP: Fix event message generation using a long URL path
>   WPS UPnP: Handle HTTP initiation failures for events more properly
>
>   These patches are available from https://w1.fi/security/2020-1/
>
> - Update to hostapd v2.10 or newer, once available
>

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

@phreedom @ninjatrappeur

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89919
base-commit: a9627ecc384c0624c7f1ceabb31572ba42340332
