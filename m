From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkYarnPackage output requisites on deps modules needlessly
Date: Thu, 03 Feb 2022 12:47:17 +0000
Message-ID: <157985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157985
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've played with mkYarnPackage to package rmfakecloud here:
http://cgit.notk.org/asmadeus/nixos-config.git/tree/pkgs/rmfakecloud/default.nix

My real problem is that the final package, which just contains two standalone binaries that should only depend on libc, also pull in the yarn dependencies in their closure -- but that is also true of the yarn package. This is annoying because I build on a different machine and nix copy needs to copy much more than needed, as well as for systemd-confinement which will bind mount more paths than required in the service.

I couldn't figure how the requisite gets pulled in after investigation, even modifying mkYarnPackage and playing with repl, so would appreciate help investigating and removing the dep.
If all else fails I've been told I can do what I want with `removeReferencesTo`, but in this case I really think the reference is an artifical artefact of how mkYarnPackage works and could (should?) be fixed at a higher level.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git clone http://cgit.notk.org/asmadeus/nixos-config.git && cd nixos-config`
2. `nix -L build .#rmfakecloud.yarnDeps`
3. observe we only have a bunch of static files, but the output requisites contain ui-modules which is the modules (`deps` in `mkYarnPackage`)
```
$ nix-store -q --requisites result
...
/nix/store/5xcl8bbmxclfk1dlyr2v0fpxcc2lws4z-ui-modules-0.0.6
...
$ find result/
... assets and static files...
```
4. The same can be observed with `.#rmfakecloud` which ironically requisites ui-modules but not ui...


### Expected behavior
The dependency on ui-modules should be present in the derivation, but not for the output path.

### Additional context
I thought it was because of the `node_modules` attribute of the derivation, but I've tried removing it by editing the nixpkgs module (removing it and using ${deps}/node_modules as a string) and that didn't make a difference, so there must be something else...

Note the construct of `mkDerivation (attrs // { ...stuff.. })` is annoying because that means we can't override everything in attrs (in particular among other things I wanted to remove doDist and couldn't...), perhaps the two sets should be inverted? That'd avoid most of the `attrs.foo or ...` patterns too.

### Notify maintainers
(note quite sure there, sorry if not concerned) @zimbatm @moretea @yu-re-ka 

### Metadata
running on nixpkgs efeefb2af1469a5d1f0ae7ca8f0dfd9bb87d5cfb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157985
