From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mod_cspnonce: init at 1.3
Date: Mon, 20 Jul 2020 12:50:33 +0000
Message-ID: <93527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93527
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Packaged mod_cspnonce which deals with Content Security Policy.
This module enables a carefully generated nonce to be added in the server headers and thus improving CSP of the server.

I have it running on my server and works like a charm.

The way I have it running is:
```
  services.httpd.extraModules = [
    "rewrite" "headers" "proxy" "proxy_http" "proxy_ftp"
    { name = "cspnonce"; path = "${pkgs.mod_cspnonce}/modules/mod_cspnonce.so"; }
  ];

```
and...
```
  services.httpd.virtualHosts."searx.gnu.style".extraConfig = ''
    Header set Content-Security-Policy "script-src 'self' 'nonce-%{CSP_NONCE}e';
  '';
```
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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93527
base-commit: 8401f08ed31932f75855843907f9e6829327771d
