From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Tue, 30 Mar 2021 23:35:06 +0000
Message-ID: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When using flake.nix along side configuration.nix to do `nixos-rebuid`, `nixpkgs.config.allowUnfreePredicate` can no longer be used to allow unfree package to build.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable flakes and use it to manage system configuration.
1. Set `nixpkgs.config.allowUnfreePredicate = (pkg: true)`
2. Set `environment.systemPackages = [ hello-unfree ];` or use unfree options such as the nvidia driver.
3. See the refuse-to-evaluate error.
   ```
   error: Package ‘example-unfree-package-1.0’ in /nix/store/17457fc7h1d2z9ivm458xvka6nq6lv0n-source/pkgs/applications/misc/hello-unfree/default.nix:19 has an unfree license (‘unfree’), refusing to evaluate.
   ```
**Expected behavior**
`allowUnfreePredicate` or equivalent options be available in `configuration.nix` or `flake.nix`

**Screenshots**
![Screenshot_20210331_073234](https://user-images.githubusercontent.com/44064051/113069606-48d60c80-91f3-11eb-848b-b56aea2d5f7a.png)

**Additional context**

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.55, NixOS, 20.09.20200805.8e2b14a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210308_1c0e3e4`
 - channels(shamrock): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118115
