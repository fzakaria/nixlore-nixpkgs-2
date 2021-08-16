From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mpg123: Refactor, 1.26.5 -> 1.28.2
Date: Mon, 16 Aug 2021 19:38:58 +0000
Message-ID: <134349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134349
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Started out as a small change to only add audio support on Darwin, turned into a slightly bigger refactoring & bump.

Dunno how to test mpg123 itself but I tested libout123 via sidplayfp:

```
nix-build -E 'with import ./. { }; sidplayfp.override { out123Support = true; }'
curl -Ls 'https://hvsc.csdb.dk/MUSICIANS/L/Linus/I_Dug_Some_Graves_Youll_Never_Find.sid' | ./result/bin/sidplayfp -
```

![Bildschirmfoto_2021-08-16_19-22-50](https://user-images.githubusercontent.com/23431373/129604181-7b8b49e0-6f3c-41e4-b979-05e7fcabb937.png)

JACK errors are fine since I'm not running a JACK server. I don't get these messages on macOS despite it loading the JACK module, not sure if something's borked there or if it just fails silently instead.

---

CC @Radvendii I touched your changes for cross-compiling to Windows abit without testing, I think everything should still be fine?

- `stdenv.targetPlatform` AFAIU is mostly for stuff like compilers that produce further binaries while `stdenv.hostPlatform` should be correct in this case, see https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters
- restricting `alsa-lib` to `isLinux` makes more sense to me than `!isDarwin && !isWindows`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134349
base-commit: b80bcc97a40515b63e8f36d18b9de3713b1ed42f
