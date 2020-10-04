From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [security/acme] Enabling OCSP Must-Staple causes Lego to fail
Date: Sun, 04 Oct 2020 18:13:13 +0000
Message-ID: <99584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99584
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`security.acme.certs.<name>.ocspMustStaple = true;` causes Lego to fail.

**To Reproduce**
Steps to reproduce the behavior:
1. In `configuration.nix` set `security.acme.certs.<name>.ocspMustStaple = true;` on an enabled certificate.
2. Switch to this configuration.
3. Observe `acme-<name>.service` fail. Lego complains about an unrecognized (really misplaced) `-must-staple` flag.

**Expected behavior**
The certificate will be successfully fetched, with Must-Staple enabled.

**Screenshots**
~~If applicable, add screenshots to help explain your problem.~~

**Additional context**
I think the problematic code is here:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme.nix#L124
`--must-staple` should not be in commonOpts, it should instead be in runOpts and renewOpts. Lego runs successfully when `[ "--must-staple" ]` is added to `security.acme.certs.<name>.extraLegoRunFlags` and `extraLegoRenewFlags`.

**Notify maintainers**
@aanderse @andrew-d @arianvp @emilazy @flokli @m1cr0man (the acme team)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 21.03.20200915.00bf6ab (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `"nixos-21.03pre244932.84d74ae9c9c"`
 - channels(astro): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: security/acme.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99584
