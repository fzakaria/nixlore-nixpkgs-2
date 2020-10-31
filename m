From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libretro.* marked as broken
Date: Sat, 31 Oct 2020 01:55:27 +0000
Message-ID: <102203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102203
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

https://github.com/NixOS/nixpkgs/pull/101736 was a little bit too aggressive on the `libretro.*` package set. This PR set the entire package set as broken, even though only a few packages were.

**To Reproduce**
Steps to reproduce the behavior:
1. Add this to your `environment.systemPackages`: `(retroarch.override { cores = with libretro; [ beetle-snes mgba mupen64plus parallel-n64 snes9x snes9x2010 yabause ]; })` - note your configuration won't evaluate (unless you have set `allowBroken = true;`)

**Expected behavior**
A clear and concise description of what you expected to happen.

Many of the packages in `libretro.*` aren't actually broken, so we should mark the broken packages individually instead of every package under `libretro.*`. Specifically [this line](https://github.com/NixOS/nixpkgs/blob/edb26126d98bc696f4f3e206583faa65d3d6e818/pkgs/misc/emulators/retroarch/cores.nix#L52) is too aggressive.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@edwtjo @hrdinka @MP2E any motivation to tackle this?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libretro
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102203
