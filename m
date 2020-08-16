From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] nginx: update nginxMainline and nginxModules
Date: Sun, 16 Aug 2020 10:24:13 +0000
Message-ID: <95573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95573
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update nginxMainline to 1.19.2
Update nginxModules:
 - brotli to 2020.04.23
 - develkit to v0.3.1
 - echo to v0.62
 - cache-purge to 2.5.1
 - http_proxy_connect_module to 2020.07.24
 - modsecurity-nginx to v1.0.1
 - naxsi to 2020.08.15
 - opentracing to 2020.08.15
 - pam to v1.5.2
 - push-stream to 2020.05.03
 - shibboleth to 2020.08.12
 - subsFilter to 2019.08.06
 - upstream-check to 2019.11.03
 - statsd - change mirror

Changed in nginxModules name `source` to nginxModules name.

Result:
```
./result/bin/nginx -V 2>&1 | sed -e 's|--|\n--|g'
...
--add-module=/nix/store/6pb7j6kymf3y4xs5blp3g8mwin2j22kk-dav
--add-module=/nix/store/y39g23fn8ikzcd1iy3b1bclqwjk2qmxd-moreheaders

```
cc @Mic92 @aanderse @ajs124

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95573
base-commit: e207de63f4f4a8f377eed1f522dc872f338eb26c
