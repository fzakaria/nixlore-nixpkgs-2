From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME needs to check revocation for unexpired certificates.
Date: Sat, 10 Jul 2021 10:44:01 +0000
Message-ID: <129838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129838
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Right now the acme service never contacts the outside world if the certificate expires more than `validMinDays` into the future. This behaviour is incorrect as the certificate may be revoked, or the CA may plan to revoke the certificate at any point before the actual expiry date. Therefore the CA must be contacted regularly so that the certificate can be renewed if required. This ensures that the certificate can be refreshed without downtime for a planned revocation or for minimal downtime upon unplanned revocation. 

**Additional context**

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/security/acme.nix#L283-305

Planned revocation isn't yet specced out or implemented. But checking for revoked certs should be done.
https://mailarchive.ietf.org/arch/msg/acme/b-RddSX8TdGYvO3f9c7Lzg6I2I4/#

**Notify maintainers**
@roberth
@aanderse @andrew-d @arianvp @emily @flokli @m1cr0man

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- security.acme
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129838
