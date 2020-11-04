From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: no sounds in 32 bit games
Date: Wed, 04 Nov 2020 21:39:51 +0000
Message-ID: <102828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102828
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can't get sound in any 32-bit apps running them with wine.

**To Reproduce**
Steps to reproduce the behavior:
1. use the following config
```
  sound.enable = true;
  hardware.pulseaudio.enable = true;
  hardware.opengl.driSupport32Bit = true;
  hardware.opengl.extraPackages32 = with pkgs.pkgsi686Linux; [ libva ];
  hardware.pulseaudio.support32Bit = true;
  ...
  environment.systemPackages = [ pkgs.wine ];
```
2. `wine ./game.exe`
3. enjoy no sound

**Expected behavior**
Sound working in game.

**Additional context**
Tried Among Us, Hades, Your Turn To Die ([free game](https://vgperson.com/games/yourturntodie.htm)) a few old other old games

**Notify maintainers**
@avnik @7c6f434c @bendlas 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.16, NixOS, 20.09.1469.13d0c311e3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20201020_e0ca98c`
 - channels(root): `"nixos-20.09.1469.13d0c311e3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102828
