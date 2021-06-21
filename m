From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyQt5 fails in nix-shell ("Could not find the Qt platform plugin")
Date: Mon, 21 Jun 2021 15:34:18 +0000
Message-ID: <127277.c865130858@nixpkgs.nixlore.dev>
In-Reply-To: <127277@nixpkgs.nixlore.dev>
References: <127277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127277#issuecomment-865130858
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a case of https://nixos.wiki/wiki/Qt#qt.qpa.plugin:_Could_not_find_the_Qt_platform_plugin_.22xcb.22_in_.22.22. (#65399).

Basically, the problem is that the QT5 applications require certain environment variables to be set. If you are just running pyqt5 through CLI, those env vars are not set, and I've not found a good way to do that. The best workaround I've found is packaging whatever pyqt5 application into a python-installed GUI script (i.e. https://setuptools.readthedocs.io/en/latest/userguide/entry_point.html), and then wrapping that with ``wrapQtAppsHook``). This path doesn't work from the CLI, though I guess you could probably figure out some way to create a shell that sets the same env vars that ``wrapQtAppsHook`` does.
