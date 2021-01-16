From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AppImage-run segfaults on LittleWeeb (problem with electron-based appimages?)
Date: Sat, 16 Jan 2021 22:26:28 +0000
Message-ID: <109576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109576
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
AppImage-run segfault without any meaningful error on some programs like LittleWeeb, notably the one based on electron as reported [here](https://discourse.nixos.org/t/cant-run-an-appimage-app/10443/8). I would suggest:

1. to add errors in the appimage-run code in case an assertion fails
2. make sure that by default appimage-run loads most libraries that are frequently assumed to be present in systems, in particular one requires by electron
3. make sure that electron sandboxed app can be run correctly (not sure it works since buildFhsUserEnv seems to be based on bubblewrap that forbid fuse for security reasons).

**To Reproduce**
Steps to reproduce the behavior:
1. Download [LittleWeeb](https://github.com/littleweeb/Desktop/releases/download/v0.4.0_linux/LittleWeeb-0.4.0.303.AppImage)
2. run:
```
$ appimage-run ~/Documents/Logiciels/Multimedia/fSpy/LittleWeeb-0.4.0.303.AppImage
LittleWeeb-0.4.0.303.AppImage installed in /home/me/.cache/appimage-run/e76971bc65ab44285776e178b26f7b7872412ee0ec495ff204c13cb1fe091a35
Segmentation fault (core dumped)
```

**Expected behavior**
I would not expect a segfault.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
Since there is no explicit maintainer, here is a lit of people that pushed to that project @symphorien @jtojnar @bignaux 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

warning: unknown setting 'extra-sandbox-paths'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a, nixos-unstable-21.03pre257780.e9158eca70a"`
 - channels(leo): `"local-nixpkgs-unstable-21.03pre263579.495066a47fc, local-nixos-unstable-21.03pre262347.257cbbcd3ab, test, home-manager, nixos-unstable-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109576
