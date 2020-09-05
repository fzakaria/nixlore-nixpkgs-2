From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: specialisation + flakes results in infinite recursion
Date: Sat, 05 Sep 2020 19:09:31 +0000
Message-ID: <97255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97255
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Example config
```
specialisation.gnome3 = {
  inheritParentConfig = true;
  configuration = {
    services.xserver.desktopManager = {
      pantheon.enable = lib.mkForce false;
      gnome3.enable = true;
    };
  };
};
```

gives me this [full traceback](https://gist.github.com/worldofpeace/2fdb54b73cd1b7bfebf899433f2c4332).

**To Reproduce**
Steps to reproduce the behavior:
1. Use `specialisation` your nixos-config while using nix flakes 
2. infinite recursion

**Additional context**
Code in nixos https://github.com/NixOS/nixpkgs/blob/f439dc71011a95d527ba115ea5a7b9764616b42b/nixos/modules/system/activation/top-level.nix#L151

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97255
