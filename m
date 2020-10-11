From: "AstroSnail" <AstroSnail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling NixOS autoUpgrade doesn't work
Date: Sun, 11 Oct 2020 17:19:07 +0000
Message-ID: <100261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100261
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`system.autoUpgrade.enable = true;` creates a broken systemd service, which does not run successfully.

**To Reproduce**
Steps to reproduce the behavior:
1. In `configuration.nix` set `system.autoUpgrade.enable = true;`.
2. Switch/test this configuration.
3. Run `systemctl start nixos-upgrade.service`.
4. Observe it fail. It complains about an unrecognized flag `--no-build-output`.

**Expected behavior**
The service should run successfully, enabling the system to stay up-to-date automatically.

**Screenshots**
~~If applicable, add screenshots to help explain your problem.~~

**Additional context**
I think the problematic code is here:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/auto-upgrade.nix#L112
`--no-build-output` is not recognized by `nixos-rebuild` in my configuration. If it does work elsewhere, it might be missing a check.

**Notify maintainers**

@Kloenk (last touched the module)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.65, NixOS, 21.03.20200915.00bf6ab (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `"nixos-21.03pre246062.420f89ceb26"`
 - channels(astro): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nixos/autoUpgrade
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100261
