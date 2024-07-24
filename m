From: "AlephNought0" <AlephNought0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is set as default for 'inode/directory'. This cannot be configured otherwise
Date: Wed, 24 Jul 2024 10:52:51 +0000
Message-ID: <259239.c2247595131@nixpkgs.nixlore.dev>
In-Reply-To: <259239@nixpkgs.nixlore.dev>
References: <259239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259239#issuecomment-2247595131
X-GitHub-Login: AlephNought0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make sure your application is correct (check the .desktop file in store). E.g. for Nautilus it was `org.gnome.Nautilus.desktop` in my case.

I can confirm that the desktop file I was using was correct. Despite that the problem still remained. Right now however, the problem got magically fixed and I am not sure how. I was just reinstalling dolphin and kate and some dependencies for them (I do not want to use plasma) and somehow it magically started working. I checked xdg-open and now it only checks for mimelist inside my home directory which I believe is the desired result.

I am not sure if this even fixed it but I guess I will leave it here just in case it really does. I was using a mix of kdePackages and libsForQt5 packages but after I switched everything to libsForQt5 (kdePackages are bugged for me for whatever reason) it started working. Here is the list of the packages.

```
                libsForQt5.ffmpegthumbs
                libsForQt5.qtwayland
                libsForQt5.qtsvg
                libsForQt5.kiconthemes
                libsForQt5.kdf
                libsForQt5.kio-extras
                libsForQt5.kio-admin
                libsForQt5.plasma-integration
                libsForQt5.kdegraphics-thumbnailers
                libsForQt5.kservice
                libsForQt5.kfind
                libsForQt5.kdbusaddons
                libsForQt5.kfilemetadata
                libsForQt5.kconfig
                libsForQt5.kcoreaddons
                libsForQt5.kguiaddons
                libsForQt5.ki18n
                libsForQt5.kitemviews
                libsForQt5.kwidgetsaddons
                libsForQt5.kwindowsystem
                libsForQt5.kate
                libsForQt5.dolphin
                shared-mime-info
```

Maybe it was kde packages that interfered with the mime stuff.
