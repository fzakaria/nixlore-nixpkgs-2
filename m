From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] getdns, stubby: update 1.6.0 -> 1.7.0, 0.3.0 -> 0.4.0
Date: Fri, 28 May 2021 18:15:46 +0000
Message-ID: <124783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124783
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release of getdns and stubby: https://getdnsapi.net/releases/

I also rewrote the NixOS module to use the "settings" method of configuration. This is breaking change from the current configuration. Stubby has a uselessly minimal default internal configuration, but a recommended example configuration, which I convert from YAML to JSON during the build, and then document in the module that this can be used to build a proper configuration.

The a new configuration looks like this, which is a departure from how these things are normally configured. An alternative would be to extract `pkgs.stubby.passthru.settingsExample` and call `mkOption` in `options` for each top-level item or map `mkDefault` to the top-level of settings in `config`.
```
{ pkgs, ... }:

{
  services.stubby = {
    enable = true;
    settings = pkgs.stubby.passthru.settingsExample // {
      upstream_recursive_servers = [{
        address_data = "158.64.1.29";
        tls_auth_name = "kaitain.restena.lu";
        tls_pubkey_pinset = [{
          digest = "sha256";
          value = "7ftvIkA+UeN/ktVkovd/7rPZ6mbkhVI7/8HnFJIiLa4=";
        }];
      }];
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
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124783
base-commit: d471a92e8d0a9d9b5110463ffc7b6d75a8b948c2
