From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Tue, 27 Sep 2022 16:51:23 +0000
Message-ID: <182618.c1259784625@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1259784625
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding fish to the test VM config is even worse than on my real machine. For some reason, not even GNOME Shell has `XDG_DATA_DIRS` set correctly, whereas on my PC it only seems to affect terminal emulators. Using the following config snippet:

```nix
  programs = {
    fish = {
      enable = true;
    };
  };
  users.defaultUserShell = pkgs.fish;
  users.extraUsers.jtojnar.useDefaultShell = true;
```
