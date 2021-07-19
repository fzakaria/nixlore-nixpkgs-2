From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Webex Client for Linux
Date: Mon, 19 Jul 2021 14:51:34 +0000
Message-ID: <122744.c882612639@nixpkgs.nixlore.dev>
In-Reply-To: <122744@nixpkgs.nixlore.dev>
References: <122744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122744#issuecomment-882612639
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completely new to Nix, but am interested in this as well!

I haven't tried it at my day job, but the app has worked well in my limited testing. ~The audio device names look very unfamiliar, but they do map correctly to my mic and speaker.~ [ edit: seems like these unfamiliar names relate to nixos in general rather than webex ]

Had to change the version and shasum since the package has been updated though. It seems they don't publish versioned urls.
```
  src = fetchurl {
    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Official-Package/Webex.deb";
    sha256 = "5b15f4f71024685baa3675e2e1f33d0572cb75943b618ccf67673b04c70904cc";
  };
```
Ran it like so first:
`nix-build -E 'with import <nixpkgs> {}; callPackage ./webex.nix`
`./result/bin/webex`

Then installed it with home-manager:
```
  home-manager.users.skogsbrus = { pkgs, ... }: {
    home.packages = [
      (pkgs.callPackage ./webex.nix {})
    ];
  };
```
