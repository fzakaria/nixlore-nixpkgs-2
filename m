From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PyQt5 fails in nix-shell ("Could not find the Qt platform plugin")
Date: Tue, 22 Jun 2021 03:47:26 +0000
Message-ID: <127277.c865505501@nixpkgs.nixlore.dev>
In-Reply-To: <127277@nixpkgs.nixlore.dev>
References: <127277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127277#issuecomment-865505501
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to work around this by setting `QT_PLUGINS_PATH`.

Presumably a shell hook could be created which sets this env.
At a pinch it might also be possible to patch pyqt to setenv it before it tries to load Qt shared libraries.
