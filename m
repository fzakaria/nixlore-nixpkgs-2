From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `disabledModules` usage can cause NixOS manual build failures in combination with `documentation.nixos.includeAllModules`
Date: Thu, 11 Jun 2020 06:48:42 +0000
Message-ID: <90124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90124
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`disabledModules` usage can cause NixOS manual build failures in combination with `documentation.nixos.includeAllModules` being enabled.

**To Reproduce**
Steps to reproduce the behavior:
1. Use `disabledModules` to disable a module that is referenced by one of the hand-written portions of the NixOS manual (like the release notes). Example: `disabledModules = [ "services/networking/dnscrypt-proxy2.nix" ];`, which has references to its options from `nixos/doc/manual/release-notes/rl-2003.xml`.
2. Set `documentation.nixos.includeAllModules = true`.
3. Do a `nixos-rebuild`, watch it fail to build the NixOS manual due to a dangling reference.

**Expected behavior**
Personally, I find having my local modules included in locally built versions of the manual more useful than having links/references to modules from hand-written portions of the manual, so I'd expect the build to succeed (possibly with a warning about missing references).

On the flip side, I can see this is very much an edge case, and other people may prefer the current behaviour. Although it will likely mean incidental manual breakages down the line when module options change without the hand-written portions of the manual altering to match.

**Notify maintainers**
@Infinisil ?

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.4, NixOS, 20.09.git.ef2e20ad3e7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(shados): `"home-manager, nixos-1903-19.03.173684.c8db7a8a16e"`
 - channels(root): `"nixos-20.09pre228622.029a5de0839"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90124
