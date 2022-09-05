From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Mon, 05 Sep 2022 14:50:07 +0000
Message-ID: <189851.c1237157614@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1237157614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be handles by the `xdg-desktop-portal`’s [OpenURI portal](https://github.com/flatpak/xdg-desktop-portal/blob/90fdaea9812a3bd7ee29aaead9b5dd3f29a57544/src/open-uri.c).

Do you see anything relevant in the systemd journal when you click the link?

`xdg-settings` is not relevant here, you should check `gio mime x-scheme-handler/https`.

And you will need to check that the portal systemd service has access to installed desktop files in `XDG_DATA_DIRS`. Running `systemd-run --user --pipe gio mime x-scheme-handler/https` will probably be the easiest.
