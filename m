From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dolphinEmuMaster ui doesn't match the rest of my desktop
Date: Mon, 19 Oct 2020 20:12:50 +0000
Message-ID: <101092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101092
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I have upgraded from `20.03` to `20.09-pre` and the `dolphinEmuMaster` `qt` ui doesn't look right anymore. See **Screenshots** section for how the ui looks. See **Expected behavior** for how the ui should look.

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade to `20.09`
2. Install `dolphinEmuMaster`
3. Run `dolphin-emu-master` or `dolphin-emu` and look at the ui

**Expected behavior**
A clear and concise description of what you expected to happen.

I would like the ui to look like the rest of my desktop. Like this:

![Screenshot_20201019_160555](https://user-images.githubusercontent.com/7755101/96506061-fd233e00-1224-11eb-8b7e-6afbd0d4d9d1.png)

**Screenshots**
If applicable, add screenshots to help explain your problem.

![Screenshot_20201019_155809](https://user-images.githubusercontent.com/7755101/96505502-35764c80-1224-11eb-9d29-d28f8f55d255.png)

**Additional context**
Add any other context about the problem here.

I am guessing that the issue is in `top-level/all-packages.nix` `dolphinEmuMaster` is built with `qt5.callPackage` instead of `libsForQt5.callPackage`, because when I build with the latter the ui looks fine.

**Notify maintainers**

@MP2E @ashkitten or @ttuegel in case they are able to help :man_shrugging:

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.70, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixosUnstable-20.09pre242714.a31736120c5"`
 - nixpkgs: `/nix/store/9pj63qfmvczn94wdas3vk3802hjm51m7-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dolphinEmuMaster
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101092
