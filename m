From: "hansjoergschurr" <hansjoergschurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/security/acme: Issuing multiple certificates fails due to wrong file permissions
Date: Thu, 04 Jun 2020 20:20:46 +0000
Message-ID: <89502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89502
X-GitHub-Login: hansjoergschurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have acme configured to issue multiple certificates via DNS validation for two different users:
```
security.acme = {
  acceptTerms = true;
  email = "me@example.com";
  certs."example.com" = {
    user = "nginx";
    domain = "*.example.com";
    dnsProvider = "gandiv5";
    credentialsFile = "/var/lib/secrets/gandi-api-key";
    dnsPropagationCheck = true;
  };
  certs."example.org" = {
    user = "service2";
    domain = "example.org";
    dnsProvider = "gandiv5";
    credentialsFile = "/var/lib/secrets/gandi-api-key";
    dnsPropagationCheck = true;
   };
 };
```
(the configuration is lightly edited for privacy). Both domains are using the same API key. The user "service2" is a system user.

When switching to this configuration one oft the acme-....service units fails to run with the error:
```
systemd[1]: Starting Renew ACME Certificate for example.org...
xy0l3na1dvjv71vj3q72lypg96pz4h7n-acme-start[8606]: 2020/06/04 22:05:20 Could not load RSA private key from file accounts/acme-v02.api.letsencrypt.org/me@example.com/keys/me@example.com.key: open accounts/acme-v02.api.letsencrypt.org/me@example.com/keys/me@example.com.key: permission denied
xy0l3na1dvjv71vj3q72lypg96pz4h7n-acme-start[8606]: 2020/06/04 22:05:20 Could not load RSA private key from file accounts/acme-v02.api.letsencrypt.org/me@example.com/keys/me@example.com.key: open accounts/acme-v02.api.letsencrypt.org/me@example.com/keys/me@example.com.key: permission denied
systemd[1]: acme-example.org.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: acme-example.org.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Renew ACME Certificate for example.org.
warning: error(s) occurred while switching to the new configuration
```

Indeed the folder `/var/lib/acme/.lego/accounts/` is owned by the user for the other unit (`nginx` in this example). It seems non-deterministic which unit fails.

**To Reproduce**
Steps to reproduce the behavior:
1. Add the configuration to `configuration.nix`
2. Setup the api key in `/var/lib/secrets/gandi-api-key`
3. Run `nixos-rebuild switch`

**Expected behavior**
Two services `acme-example.com.service` and `acme-example.org.service` are started and two certificates are issued. The certificates should be readable by the corresponding system user.

**Notify maintainers**
@aanderse @andrew-d @arianvp @flokli @m1cr0man 

**Metadata**
``` 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.2015.e7752db2fb6 (Markhor)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2015.e7752db2fb6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89502
