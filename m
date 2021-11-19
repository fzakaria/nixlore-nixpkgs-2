From: "joeriexelmans" <joeriexelmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken package: groove
Date: Fri, 19 Nov 2021 17:13:17 +0000
Message-ID: <146645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146645
X-GitHub-Login: joeriexelmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Broken package: 'groove'


### Steps to reproduce
Install package. Run 'groove-simulator'. File -> New Grammar... Try to save, get an exception.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.4015.5c02380de39 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(maestro): `"nixpkgs-21.11pre330734.5cb226a06c4"`
 - channels(root): `"nixos-hardware, nixos-21.05.4116.46251a79f75"`
 - nixpkgs: `/home/maestro/.nix-defexpr/channels/nixpkgs`

Permalink to broken package:
https://github.com/NixOS/nixpkgs/blob/715f63411952c86c8f57ab9e3e3cb866a015b5f2/pkgs/applications/science/programming/groove/default.nix

### Steps to resolve
It seems that the broken Nix package depends on OpenJDK17.
Found that running their latest version (5.8.1) from SourceForge with the much older OpenJDK8 works just fine. Did not test with OpenJDK11.
Probably just have to depend on an older Java version. Package version can also be bumped to 5.8.1.

Don't have sufficient knowledge of Nix to fix this myself.

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146645
