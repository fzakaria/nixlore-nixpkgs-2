From: "pniedzwiedzinski" <pniedzwiedzinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing `nix-shell -p yarn2nix`
Date: Fri, 16 Apr 2021 15:21:39 +0000
Message-ID: <119633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119633
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
While trying `nix-shell -p yarn2nix` it throws errors:
```
warning: unknown setting 'experimental-features'
error: while evaluating 'assertValidity' at /nix/store/inxp05mljschz5pkd8f6xyqs2vl2qbcj-stable-20.09.3827.389249fa9b3/stable/pkgs/stdenv/generic/check-meta.nix:252:20, called from /nix/store/inxp05mljschz5pkd8f6xyqs2vl2qbcj-stable-20.09.3827.389249fa9b3/stable/pkgs/stdenv/generic/make-derivation.nix:300:18:
while evaluating 'checkValidity' at /nix/store/inxp05mljschz5pkd8f6xyqs2vl2qbcj-stable-20.09.3827.389249fa9b3/stable/pkgs/stdenv/generic/check-meta.nix:233:19, called from /nix/store/inxp05mljschz5pkd8f6xyqs2vl2qbcj-stable-20.09.3827.389249fa9b3/stable/pkgs/stdenv/generic/check-meta.nix:253:18:
while evaluating the attribute 'meta.platforms' at /nix/store/inxp05mljschz5pkd8f6xyqs2vl2qbcj-stable-20.09.3827.389249fa9b3/stable/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:360:30:
attribute 'platforms' missing, at /nix/store/inxp05mljschz5pkd8f6xyqs2vl2qbcj-stable-20.09.3827.389249fa9b3/stable/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:359:15
```
The same happens on all branches: unstable, 20.09 and even 20.03, so it looks like a problem with my setup (??)

Doesn't work on current master:
```
nix-shell -p yarn2nix -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/2461d457722bd10868e1b056e6b3b4dc43191ec6.tar.gz
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p yarn2nix`

**Additional context**
`platforms` are inherited from nodejs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L360

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.109, NixOS, 20.09.3786.a7ff7a57c96 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'experimental-features'
 - version: `nix-env (Nix) 2.3.10`
warning: unknown setting 'experimental-features'
 - channels(pn): `"home-manager-20.09, nixos-21.05pre282669.e019872af81, nixpkgs, old-20.03.3328.6d1a044fc9f, stable-20.09.3827.389249fa9b3, unstable-21.05pre282669.e019872af81"`
warning: unknown setting 'experimental-features'
 - channels(root): `"nix-ld, nixos-20.09.3786.a7ff7a57c96"`
warning: unknown setting 'experimental-features'
 - nixpkgs: `/home/pn/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - yarn2nix
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119633
