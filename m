From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alsa-lib and alsa-plugins: impurities by default
Date: Thu, 18 Aug 2022 16:40:15 +0000
Message-ID: <187308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187308
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When a derivation/program is built with alsa-lib at a specific version, it will look up `ALSA_PLUGIN_DIR` up at runtime, and discover the version of `alsa-plugins` that is available in the current system's closure on NixOS. This leads to errors like

```
ALSA lib pcm.c:2655:(snd_pcm_open_conf) Either /nix/store/mdgpj79x2j8hmdlzpiby6g9dw631h7r4-alsa-plugins-1.2.7.1/lib/alsa-lib/libasound_module_pcm_pulse.so cannot be opened or _snd_pcm_pulse_open was not defined inside
```

This is because the derivation/program I am running was built with `alsa-lib` 1.2.6, but it is discovering `alsa-plugins` 1.2.7.1 at runtime, which makes this incompatible.

I believe this is an undiscovered impurity that has not been discovered since alsa-lib has not been updated for years. But now that it has, the impurity is obvious.

`alsa-lib` in Nixpkgs was updated recently which exacerbates the issue.
- https://github.com/NixOS/nixpkgs/commit/a1edc2fe67a6efd0c4fd0febb8008091daa5c2ef
- https://github.com/NixOS/nixpkgs/commit/020ca659d7fd00f117c6aa308d1aaa276480f1f8

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build a program that uses alsa-lib from an older Nixpkgs like 22.05 or 21.11
2. Run it, and see if it errors out similar to the error I posted

### Expected behavior
That the impurity would be fixed and unable to occur, like most things in Nixpkgs.

### Additional context
This was discovered mainly from debugging the following PR to Godot
https://github.com/NixOS/nixpkgs/pull/186692#issuecomment-1219604294

### Notify maintainers
@L-as 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.11 (Raccoon), 22.11.20220729.2a93ea1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `""`
 - channels(matthew): `""`
 - nixpkgs: `/nix/store/1ha33ma070pyxw5kkcx61qi7ypzzxzah-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187308
