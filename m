From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme: wrong permssions for .well-known/acme-challenge/* / 403
Date: Thu, 10 Dec 2020 21:34:53 +0000
Message-ID: <106603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106603
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since 20.09, renewing Let's Encrypt-certificates fail with lighttpd.

The problem is, that:
- the files created below `.well-known/acme-challenge/` are not world-readable anymore (This is the bug.)
- lighttpd only serves world-readable files (for security reasons)
- so, trying to read the acme-challenge via http(s) results in 403, and the certificate creation fails: 
  log message: `acme: error: 403 :: urn:ietf:params:acme:error:unauthorized :: Invalid response from https://DOMAIN/.well-known/acme-challenge/...`

This is probably caused by #91121, line `UMask = 0027;`, this should probably be `UMask = 0022;`

Workaround:
- "Manually" fix the permissions during certificate-renewal, e.g. by running the following as root: 
  `while true; do ll */.well-known/acme-challenge/; chmod a+r */.well-known/acme-challenge/*; sleep 0.05; done`
- restart all renewal-services: `systemctl restart acme-DOMAIN.service`
- repeat each time new certificates are necessary, until this bug is fixed

(Note: This problem is indpendent from #101445)

**To Reproduce**
Steps to reproduce the behavior:
1. run lighttpd
2. add an acme-configuration for a domain, which is served by lighttpd
3. try to renew a certificate

**Notify maintainers**
@m1cr0man @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106603
