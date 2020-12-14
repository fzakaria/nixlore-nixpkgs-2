From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Mon, 14 Dec 2020 01:13:40 +0000
Message-ID: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
During a `nixos-rebuild`, ACME renewal can fail because the enabled local DNS server (confirmed with bind and dnsmasq) is not ready to serve requests.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable bind and an acme cert on your server
2. Perform a nixos-rebuild
3. The acme renew service usually fails

**Expected behavior**
The acme renew service should not fail.

The solution here would require a generalised way to reliably wait on the DNS server to be online. Changes need to be made in the mentioned DNS server modules more than the ACME module, despite it appearing as an ACME failure.

**Screenshots**
See [this renew service output](https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-744100208)

**Notify maintainers**
@nixos/acme

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.83, NixOS, 21.03.git.16f80f8221cM (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: lego
# a list of nixos modules affected by the problem
module: security.acme
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106862
