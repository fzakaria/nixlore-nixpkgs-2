From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lego: OVH DNS-01 is broken for subdomain certification
Date: Sat, 18 Sep 2021 09:13:47 +0000
Message-ID: <138385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138385
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Lego is unable to successfully perform DNS-01 solver. So the certificate is not updated.

`configuration.nix`
```
  security.acme = {
    acceptTerms = true;
    certs = {
      "webmail.impl.it" = {
        email = "****@impl.it";
        dnsProvider = "ovh";
        credentialsFile = "/etc/nixos/credentials/lego/impl.it-ovh-id-token";
        postRun = ''
          systemctl reload nginx
        '';
      };
    };
  };
```

`journalctl`
```
Sep 18 11:01:05 nixos acme-webmail.impl.it-start[432701]: + lego --accept-tos --path . -d webmail.impl.it --email ****@impl.it --key-type ec256 --dns ovh renew --days 30
Sep 18 11:01:06 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:06 [INFO] [webmail.impl.it] acme: Trying renewal with 101 hours remaining
Sep 18 11:01:06 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:06 [INFO] [webmail.impl.it] acme: Obtaining bundled SAN certificate
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 [INFO] [webmail.impl.it] AuthURL: https://acme-v02.api.letsencrypt.org/acme/authz-v3/3208****890
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 [INFO] [webmail.impl.it] acme: Could not find solver for: tls-alpn-01
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 [INFO] [webmail.impl.it] acme: Could not find solver for: http-01
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 [INFO] [webmail.impl.it] acme: use dns-01 solver
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 [INFO] [webmail.impl.it] acme: Preparing to solve DNS-01
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 [INFO] [webmail.impl.it] acme: Cleaning DNS-01 challenge
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 [WARN] [webmail.impl.it] acme: cleaning up failed: ovh: unknown record ID for '_acme-challenge.webmail.impl.it.'
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 [INFO] Deactivating auth: https://acme-v02.api.letsencrypt.org/acme/authz-v3/3208****890
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: 2021/09/18 11:01:07 error: one or more domains had a problem:
Sep 18 11:01:07 nixos acme-webmail.impl.it-start[432710]: [webmail.impl.it] [webmail.impl.it] acme: error presenting token: ovh: error when call api to add record (/domain/zone/it/record): Error 404: "This service does not exist"
```

I think the problem is cause because of the wrong url: `/domain/zone/it/record` I suspect it needs to be `/domain/zone/impl.it/record`

### Notify maintainers
@aanderse @andrew-d @arianvp @emilazy @flokli @m1cr0man 
### Metadata
```
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-80-generic, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre316684.79c444b5bde"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
* lego
# a list of nixos modules affected by the problem
module:
* acme
```

Upstream bug: https://github.com/go-acme/lego/issues/1492

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138385
