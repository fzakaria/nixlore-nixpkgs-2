From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: needs networkmanager to avoid crash for some users
Date: Wed, 09 Jun 2021 16:11:53 +0000
Message-ID: <126381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126381
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Upstream bug https://github.com/ValveSoftware/steam-for-linux/issues/7813 which I've been hit with has been isolated to a dependency on 32-bit libnm (in `networkmanager`). Adding it to `extraLibraries` solves the problem for me.

Another workaround is to disable the "remember password" option, but this is rather undesirable :)

**Additional context**
Logs and other info are in the upstream bug report.

**Notify maintainers**

@jonringer

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.11.20210606.fbfb794 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05pre275232.29b0d4d0b60"`
 - channels(user): `"nixos-21.05pre277486.f5e8bdd07d1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
(I use Flakes, so the old channels are not used.)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126381
