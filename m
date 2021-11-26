From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME: Removing extraDomain from certificate does not work
Date: Fri, 26 Nov 2021 22:12:26 +0000
Message-ID: <147540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147540
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After removing a domain from my list of extraDomains the acme service or that certificate still tried to renew the validation for the removed domain, which was only left as a SAN in the existing certificate at this point.

This is caused by extraDomains not being part of the calculcated hash that would force a renewal of the certificate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Request a certificate with an extraDomain
2. Drop the extraDomain
3. Renew and see how it still tries to renew the removed extraDomain

### Expected behavior
Consider removed extraDomain entries for forced renewals.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@m1cr0man

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.80, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/store/04icm0sla3xs908n4vvzw95z5rarkyz7-dvzrqx9961f3m5inyakllsh34sxz3gv4-nixos-21.05-src`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: security.acme
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147540
