From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a libretro maintainers team?
Date: Sat, 27 Nov 2021 15:25:48 +0000
Message-ID: <146402.c980643155@nixpkgs.nixlore.dev>
In-Reply-To: <146402@nixpkgs.nixlore.dev>
References: <146402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146402#issuecomment-980643155
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIR, `retroarch.cfg` is a combination of user configuration and install time configuration:

* Installing assets requires mutating retroarch.cfg. So it basically it leaves an important part of the application to be finalized at runtime -- without this there is no UI!
* The program install prefix is stored there multiple times. It means keeping the file in $HOME breaks after a while as Nix store paths get garbage collected. And for non-NixOS / flatpak, where no paths will be garbage collected, you still cannot share retroarch.cfg across systems due to the install prefix being leaked here.
* Gampad user data is stored there. That's user data, it belongs somewhere in $HOME ($XDG_DATA_DIR?). This is in conflict with the other use of the file, like where the program is installed and where its resource/asset files are.

To sum up, the file should be split in at least two separate files: one read-only part for the application (or simply build in sane defaults[1] and one mutable user configuration part to keep in $HOME.

I think I saw an upstream issue about this.

[1] IIRC, retroarch dumps lots of stuff into retroarch.cfg on startup, which makes version controlling your user data difficult and you end up with outdated configuration over time as your system remembers whatever settings was the default at the time you ran retroarch, not what the defaults are for your current retroarch.
