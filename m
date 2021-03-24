From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: soapui: 5.5.0 does not work with jdk15
Date: Wed, 24 Mar 2021 14:56:42 +0000
Message-ID: <117477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117477
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The version of SoapUI provided by nixpkgs unstable (5.5.0) does not run against jdk15, the new default.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p soapui --run soapui`

**Expected behavior**
SoapUI runs.

**Actual behavior**
SoapUI hangs on the splash screen.

**Screenshots**
![image](https://user-images.githubusercontent.com/2133510/112330294-47a25e00-8c8e-11eb-8a8f-93642f64d01b.png)

**Additional context**
Changing the derivation to use JDK8 would be trivial, but it might be preferable to finish and merge #93433 instead.

Upstream bug: https://github.com/SmartBear/soapui/issues/487

**Notify maintainers**

@Gerschtli

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.24, NixOS, 21.05.20210319.f5e8bdd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210317_8a5203d`
 - channels(root): `"nixos-21.05pre275232.29b0d4d0b60"`
 - channels(user): `"nixos-21.05pre276515.1f77a4c8c74"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ soapui ]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117477
