From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digikam is broken on release-20.09
Date: Thu, 29 Oct 2020 17:45:05 +0000
Message-ID: <98879.c718915741@nixpkgs.nixlore.dev>
In-Reply-To: <98879@nixpkgs.nixlore.dev>
References: <98879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98879#issuecomment-718915741
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file `all-packages.nix` shows a wild mix of qt dependencies.

```
  kdeApplications =
    let
      forQt512 =
        import ../applications/kde {
          libsForQt5 = libsForQt512;
          inherit lib fetchurl;
        };
      forQt515 =
        import ../applications/kde {
          libsForQt5 = libsForQt515;
          inherit lib fetchurl;
        };
      default = {
        inherit (forQt512)
          ark
          bomber bovo
          dolphin dolphin-plugins dragon
          ffmpegthumbs filelight
          granatier gwenview
          k3b
          kalzium kapptemplate kapman kate katomic
          kblackbox kblocks kbounce
          kcachegrind kcalc kcharselect kcolorchooser
          kdenetwork-filesharing kdenlive kdf kdialog kdiamond
          keditbookmarks
          kfind kfloppy
          kget
          khelpcenter
          kig kigo killbots
          klettres klines
          kmag kmines kmix kmplot
          knavalbattle knetwalk knights
          kollision kolourpaint kompare konsole
          kpat
          krdc kreversi krfb
          kshisen ksquares ksystemlog
          kteatime ktimer ktouch kturtle
          kwalletmanager
          marble
          okular
          picmi
          spectacle
          yakuake;
      };
      overrides = {
        inherit (forQt515)
          akonadi akregator elisa kaddressbook kgpg kitinerary kleopatra kmail
          kontact korganizer kpkpass kwave minuet;
      };
...
  digikam = libsForQt514.callPackage ../applications/graphics/digikam {
    opencv3 = opencv3WithoutCuda;
  };
```
