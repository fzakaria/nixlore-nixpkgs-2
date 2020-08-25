From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-tty: skip build qt5 and gtk2 libraries
Date: Tue, 25 Aug 2020 20:23:34 +0000
Message-ID: <96306.c680250571@nixpkgs.nixlore.dev>
In-Reply-To: <96306@nixpkgs.nixlore.dev>
References: <96306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96306#issuecomment-680250571
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested with this configuration:
```
  programs.gnupg.agent = {
    enable = true;
    pinentryFlavor = "tty";
  };
```
With `pinentry-tty =  (stdenv.lib.getOutput "tty" pinentry);`:

```
[2/0/5 built, 0.0 MiB DL] building qtquickcontrols-5.14.2 (installPhase): /nix/store/qcxqlgs73pjhx0aahnn0f7mziwldj35a-qtbase-5.14.2-dev/bin/qmake -install qinstall /build/qtquick
```
