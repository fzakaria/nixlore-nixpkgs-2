From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddy module doesn't work with caddy2 package
Date: Sun, 12 Jul 2020 10:36:00 +0000
Message-ID: <92992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92992
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The [NixOS Caddy module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/caddy.nix) allows to set the Caddy package to use. The default package is `caddy`, and I would expect setting `services.caddy.package` to `pkgs.caddy2` would allow me to use Caddy 2. Instead, the service fails to start.

**To Reproduce**
1. Add the following to `configuration.nix`:

```
  services.caddy = {
    enable = true;
    agree = true;
    package = pkgs.caddy2;
    config = "";
  };
```

2. Run `nixos-rebuild switch`
3. Run `journalctl -u caddy`, you'll see `Jul 12 10:28:10 nixos caddy[16485]: [ERROR] first argument must be a subcommand; see 'caddy help'`. The Caddy service is not running

**Expected behavior**
The caddy service starts successfully.

**Notify maintainers**
@filalex77 @rushmorem @fpletz @zimbatm

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1596.2faa76db27c (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: caddy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92992
