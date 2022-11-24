From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Thu, 24 Nov 2022 11:06:50 +0000
Message-ID: <199596.c1326296794@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1326296794
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the plasmoid is what fails. The plasmoid seems to be launched in a different way, independent from the desktop file. Whenever I include syncthingtray in the home manager with `plasmoidSupport = true` (which is default), the plasmoid appears in tray on next login - but no `syncthingtray` process exists. It seems to run as part of plasmashell instead and is **not** in the autostart at this point. Autostart seems to be a different way to start it as an alternative to the plasmoid stuff, the plasmoid is however what is running by default with the current syncthingtray package.

Doesn't seem like I have permissions to reopen it in place.
