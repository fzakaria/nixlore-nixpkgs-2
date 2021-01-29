From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/acme: fix documentation build
Date: Fri, 29 Jan 2021 17:53:06 +0000
Message-ID: <111186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111186
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#100356 broke the NixOS manual build:
```
manual-combined.xml:7474: element link: validity error : IDREF attribute linkend references an unknown ID "users.users._name_.extraGroups"
  7470
  7471  # /var/lib/acme/.challenges must be writable by the ACME user
  7472  # and readable by the Nginx user. The easiest way to achieve
  7473  # this is to add the Nginx user to the ACME group.
  7474  <link linkend="users.users._name_.extraGroups">users.users.nginx.extraGroups</link> = [ "acme" ];
  7475
  7476  services.nginx = {

manual-combined.xml:7492: element link: validity error : IDREF attribute linkend references an unknown ID "users.users._name_.extraGroups"
  7488      };
  7489    };
  7490  }
  7491  # Alternative config for Apache
  7492  <link linkend="users.users._name_.extraGroups">users.users.wwwrun.extraGroups</link> = [ "acme" ];
  7493  services.httpd = {
  7494    <link linkend="opt-services.httpd.enable">enable = true;</link>

manual-combined.xml fails to validate
builder for '/nix/store/66wp67l65wbnkdwdl0lv9l41b37ynfh4-nixos-manual-combined.drv' failed with exit code 3

```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111186
base-commit: d25c7c1450201c4c78d43f4153fe6b1eccf4383d
