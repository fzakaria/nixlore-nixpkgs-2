From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: comctl32.dll fails to initialize after enabling virtual desktop
Date: Fri, 22 Oct 2021 09:51:56 +0000
Message-ID: <142555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142555
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`winecfg` crashes after enabling virtual desktop, with an error related to comctl32.dll:

```
$ winecfg 
021c:err:module:LdrInitializeThunk "comctl32.dll" failed to initialize, aborting
021c:err:module:LdrInitializeThunk Initializing dlls for L"C:\\windows\\system32\\winecfg.exe" failed, status c0000005
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `wineWowPackages.stable` and `(winetricks.override { wine = wineWowPackages.stable; })` in NixOS 21.05.
1. Remove ~/.wine
2. Run `winecfg`
3. Check "Emulate a virtual desktop"
4. Click "OK"
5. Run `winecfg`

### Expected behavior

`winecfg` should not crash.

### Additional info

There are various forum threads from people experiencing this years ago on other OSes, suggesting things like [recompiling fontconfig and freetype](https://forums.gentoo.org/viewtopic-t-1068556-start-0.html) and other rather technical solutions probably not applicable to NixOS.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3892.70904d4a992 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.3892.70904d4a992, home-manager-21.05"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142555
