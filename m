From: "chenlijun99" <chenlijun99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 18 Mar 2023 20:49:57 +0000
Message-ID: <160923.c1474989176@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1474989176
X-GitHub-Login: chenlijun99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR;

The `plasma-xdg-desktop-portal-kde` needs an additional `plasma-workspace` package as build input.

---

Ok. Got the reason.

It turns out that with the new patched `xdg-open` it is possible to open some files, while for some other files it does nothing.
I am using `plasma-xdg-desktop-portal-kde` as backend for `xdg-desktop-portal` and for every `xdg-open` invocation that "does nothing", I could see the following log from `plasma-xdg-desktop-portal-kde`. 

```
xdg-desktop-portal-kde[3318]: QQmlApplicationEngine failed to load component
xdg-desktop-portal-kde[3318]: qrc:/AppChooserDialog.qml:15:1: module "org.kde.plasma.w>
xdg-desktop-portal-kde[3318]: QObject::connect: Cannot connect (nullptr)::accept() to >
xdg-desktop-portal-kde[3318]: QObject::connect: Cannot connect (nullptr)::reject() to >
xdg-desktop-portal-kde[3318]: Failed to load dialog, cannot exec
```

I suspected that the files that worked were the files for which `plasma-xdg-desktop-portal-kde` was able to pick a default program to use to open the file, while for the files that didn't work `plasma-xdg-desktop-portal-kde` tried to open an application picker dialog but failed and printed those logs. Thus I tried to add the dependency (`plasma-workspace`) that is presumably missing to the `xdg-desktop-portal-kde` package. I did it via overlay.

```nix
let
  pkgs-unstable = import inputs.nixpkgs-unstable {
    system = pkgs.system;
  };
in {
  nixpkgs.overlays = [
    (final: prev: {
      xdg-desktop-portal-kde = pkgs-unstable.xdg-desktop-portal-kde.overrideAttrs (oldAttrs: rec {
        buildInputs = oldAttrs.buildInputs ++ [pkgs-unstable.plasma-workspace];
      });
    })
  ];
}
```

After applying this change, indeed `xdg-open` started to open an application picker for the files that previously didn't work.
