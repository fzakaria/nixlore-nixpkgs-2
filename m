From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mattermost service fails to build in pure evaluation mode (e.g. with flakes)
Date: Thu, 28 Jan 2021 23:57:55 +0000
Message-ID: <111076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111076
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Enabling the mattermost service causes the the nixos configuration to fail building in `pure` mode. This makes the mattermost inusable with a flake-enabled setup.

When rebuilding this: https://github.com/NixOS/nixpkgs/blob/85abeab48b5feda4b163e5bb32f50aad1164e415/nixos/modules/services/web-apps/mattermost.nix#L9-L11

Causes this error:
```
error: --- RestrictedPathError --- nix
access to path '/nix/store/a0r1z2n1qy2if2r5yxfi7px01kn0xavh-mattermost-webapp-5.25.3/config/config.json' is forbidden in restricted mode
```
**To Reproduce**
Steps to reproduce the behavior:
1. Enable mattermost service on flake system
2. Rebuild nixos config

Alternatively, the error should be reproducable by rebuilding a non-flakes system with `--pure`.

**Expected behavior**
Service runs

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.91, NixOS, 21.03.20210121.f217c0e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/pl5nzbz7s187b7x2scj27b4wpkm1g93h-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
 - services.mattermost
# a list of nixos modules affected by the problem
module:
 - services.mattermost
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111076
