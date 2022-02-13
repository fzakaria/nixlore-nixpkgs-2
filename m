From: "sepiabrown" <sepiabrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Sun, 13 Feb 2022 16:54:54 +0000
Message-ID: <157962.c1038258585@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#issuecomment-1038258585
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PaulGrandperrin
`Feb 08 22:14:08 MacBookPaul chrome-remote-desktop[55099]: 2022-02-08 22:14:08,486:WARNING:WARNING: This system uses GDM. Some GDM versions have a bug that prevents local login while Chrome Remote Desktop is runn>`
This error comes from the flie `opt/google/chrome-remote-desktop/chrome-remote-desktop` line 1687. (You can inspect it yourself by downloading `https://dl.google.com/linux/direct/chrome-remote-desktop_current_amd64.deb` and `dpkg -x chrome-remote-desktop_current_amd64.deb .`; You can also inspect it at [google git](https://chromium.googlesource.com/chromium/src/+/45fe43dc7b5e669bd71aac0db80d16a6e0e2954f/remoting/host/linux/linux_me2me_host.py#1611).

The error refers to [here](https://gitlab.gnome.org/GNOME/gdm/-/issues/580) which says that login fails if user has an existing graphical session such as `chrome-remote-desktop`.

If you want to implement `chrome-remote-desktop` at your own risk, you may test it by adding `substituteInPlace $out/$replacePrefix/chrome-remote-desktop --replace "if display_manager_is_gdm():${"\n"}    return False;" ""` in the `patchPhase` of `default.nix`. I added the line in my [`chrome-remote-desktop-GDM`](https://github.com/sepiabrown/nixpkgs/blob/chrome-remote-desktop-GDM/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix#L49) branch which is a subbranch of this pull-request branch `sepiabrown:chrome-remote-desktop`.
