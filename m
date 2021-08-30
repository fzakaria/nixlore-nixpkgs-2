From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Mon, 30 Aug 2021 15:35:21 +0000
Message-ID: <130380.c908445189@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-908445189
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Please help test if pantheon.appcenter can work

what i have done:

```
  environment.systemPackages = with pkgs; [
    pantheon.appcenter
  ];

  services.flatpak.enable = true;
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
```

then add the ropository. i get this warning

```
[davidak@gaming:~]$ flatpak remote-add --if-not-exists appcenter https://flatpak.elementary.io/repo.flatpakrepo

Note that the directories 

'/var/lib/flatpak/exports/share'
'/home/davidak/.local/share/flatpak/exports/share'

are not in the search path set by the XDG_DATA_DIRS environment variable, so
applications installed by Flatpak may not appear on your desktop until the
session is restarted.
```

i had to type in the sudo password to add the repo

then start appcenter. i directly see the apps. did not update the repo manually

`[davidak@gaming:~]$ io.elementary.appcenter`

>Note that AppStream cache will be missing on its first run
>This means we don't have any curated AppCenter apps to show

what does that mean exactly? i see apps in appcenter, but don't see them in the application menu (like other newly installed apps on nixos)

installing and uninstalling apps work. i will logout and login to test start from menu

**Update**: starting installed flatpak apps from application menu and appcenter works after logging in again
