From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lego fails to bind to port 80 when obtaining certificates via `security.acme`
Date: Sun, 18 Sep 2022 12:49:04 +0000
Message-ID: <191795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191795
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using the `security.acme` module to obtain a certificate using `listenHTTP = ":80";`, lego fails to bind to the port because permission is denied.

### Steps To Reproduce

1. Configure acme:
```nix
  networking.firewall.allowedTCPPorts = [ 80 ];

  security.acme = {
    acceptTerms = true;

    certs."<domain>" = {
      email = "<email>";
      listenHTTP = ":80";
    };
  };
```
2. `nixos-rebuild switch`
3. `journalctl -u acme-<domain>.service` yields a result like the following:
```
Sep 18 12:10:52 taube acme-<domain>-start[58403]: + set -euo pipefail
Sep 18 12:10:52 taube acme-<domain>-start[58403]: + echo <domainhash>
Sep 18 12:10:52 taube acme-<domain>-start[58403]: + cmp -s domainhash.txt certificates/domainhash.txt
Sep 18 12:10:52 taube acme-<domain>-start[58403]: + lego --accept-tos --path . -d <domain> --email <email> --key-type ec256 --http --http.port :80 run
Sep 18 12:10:53 taube acme-<domain>-start[58419]: 2022/09/18 12:10:53 [INFO] [<domain>] acme: Obtaining bundled SAN certificate
Sep 18 12:10:54 taube acme-<domain>-start[58419]: 2022/09/18 12:10:54 [INFO] [<domain>] AuthURL: https://acme-v02.api.letsencrypt.org/acme/authz-v3/<...>
Sep 18 12:10:54 taube acme-<domain>-start[58419]: 2022/09/18 12:10:54 [INFO] [<domain>] acme: Could not find solver for: tls-alpn-01
Sep 18 12:10:54 taube acme-<domain>-start[58419]: 2022/09/18 12:10:54 [INFO] [<domain>] acme: use http-01 solver
Sep 18 12:10:54 taube acme-<domain>-start[58419]: 2022/09/18 12:10:54 [INFO] [<domain>] acme: Trying to solve HTTP-01
Sep 18 12:10:54 taube acme-<domain>-start[58419]: 2022/09/18 12:10:54 [INFO] Deactivating auth: https://acme-v02.api.letsencrypt.org/acme/authz-v3/<...>
Sep 18 12:10:54 taube acme-<domain>-start[58419]: 2022/09/18 12:10:54 Could not obtain certificates:
Sep 18 12:10:54 taube acme-<domain>-start[58419]:         error: one or more domains had a problem:
Sep 18 12:10:54 taube acme-<domain>-start[58419]: [<domain>] [<domain>] acme: error presenting token: could not start HTTP server for challenge: listen tcp :80: bind: permission denied
Sep 18 12:10:54 taube acme-<domain>-start[58403]: + echo Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
Sep 18 12:10:54 taube acme-<domain>-start[58403]: Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
Sep 18 12:10:54 taube acme-<domain>-start[58403]: + exit 10
```
### Expected behavior

`lego` binds to port 80, serves challenge successfully and downloads certificates.

### Additional context

https://github.com/NixOS/nixpkgs/blob/494fcbbe851c45875276dc141e04b73f08746170/nixos/modules/security/acme/default.nix#L327 conditionally adds `CAP_NET_BIND_SERVICE` to `CapabilityBoundingSet`. The generated service file at `/etc/systemd/system/acme-<domain>.service` contains the line `CapabilityBoundingSet=CAP_NET_BIND_SERVICE`.

The port is reachable from the outside, as confirmed using `nc`/`nc -l`.

Nothing else is bound to the port, as confirmed using `netstat -tulpn`.

When using port 50080 instead of 80, everything works as expected and without errors.

### Notify maintainers

@aanderse  @andrew-d @arianvp @emilazy @flokli @m1cr0man

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.05 (Quokka), 22.05.3065.178fea1414a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191795
