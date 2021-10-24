From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caddy: allow disabling default tlsConfig
Date: Sun, 24 Oct 2021 21:24:36 +0000
Message-ID: <142787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142787
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[caddy.nix](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/web-servers/caddy.nix) Adds a tlsConfig block to Caddyfile by default. If you now want to use `tls internal` Caddy will fail, as there will then be two different TLS configurations at the same time.

It should be possible to disable this default tlsConfig for local setups, which might not use ACME to generate certificates.

### Steps To Reproduce
```
services.caddy = {
  enable = true;
  config = ''
  :8443 {
    tls internal
  }
  '';
};
```
```
Oct 24 21:03:29 cosmos caddy[1571913]: run: loading initial config: loading new config: loading http app module: provision http: getting tls app: loading tls app module: tls: invalid configuration: automation policy 1 is the second policy that acts as default/catch-all, but will never be used
```
### Expected behavior
No errors

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.17, NixOS, 21.05.3892.70904d4a992 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3892.70904d4a992"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
services.caddy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142787
