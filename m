From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: backblaze-b2 fails to build on nixpkgs unstable
Date: Fri, 30 Apr 2021 01:25:12 +0000
Message-ID: <121221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121221
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to install `backblaze-b2`, I get:
```
error: builder for '/nix/store/y95w552hg6dq6jgi45p7ipicq8mlcl66-backblaze-b2-2.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'b2-2.1.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./b2-2.1.0-py3-none-any.whl
       > Requirement already satisfied: arrow>=0.8.0 in /nix/store/i08a76dwhf9rwql9zvl12fc693y51y9p-python3.8-arrow-1.0.3/lib/python3.8/site-packages (from b2==2.1.0) (1.0.3)
       > ERROR: Could not find a version that satisfies the requirement b2sdk<1.3.0,>=1.2.0 (from b2)
       > ERROR: No matching distribution found for b2sdk<1.3.0,>=1.2.0
       For full logs, run 'nix log /nix/store/y95w552hg6dq6jgi45p7ipicq8mlcl66-backblaze-b2-2.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/9miaw82m1wwr5m3177bw2vrj4f48d3nz-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hyp0hgnmwsp2lyzz5amq3xdkb3d8l0i0-nixos-system-luna-21.05.20210428.afd7f22.drv' failed to build
```
**To Reproduce**
Steps to reproduce the behavior:
1. Build your config with `backblaze-b2` in system packages

**Notify maintainers**
@kevincox @hrdinka

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.109, NixOS, 21.05.20210428.afd7f22 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"home-manager-20.09, nixos-20.09.3301.42809feaa9f, nixos-master, nixos-unstable-21.05pre273329.322e538df89, sops-nix"`
 - channels(tristan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.backblaze-b2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121221
