From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME module hitting account rate limits due to simultaneous cert creation
Date: Wed, 28 Oct 2020 22:54:59 +0000
Message-ID: <101981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101981
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If many certs services are started at once, they may fail and run into an account limit. @m1cr0man suspects this could be because they're writing the account data simultaneously, corrupting it.

**To Reproduce**
Steps to reproduce the behavior:
1. Boot a new server with several certs configured, all with the same email address, which hasn't yet generated any of them. I had 11.

**Expected behavior**
A single account is registered and used for all of the certs.

**Screenshots**

```
Oct 28 20:59:50 sosiego acme-$domain-start[20064]:         acme: error: 429 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-acct :: urn:ietf:params:acme:error:rateLimited :: Error creating new account :: too many registrations for this IP: see https://letsencrypt.org/docs/rate-limits/, url:
```

**Notify maintainers**
@NixOS/acme 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1469.13d0c311e3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-19.09.1300.08e503bac6d"`
 - nixpkgs: `/var/lib/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101981
