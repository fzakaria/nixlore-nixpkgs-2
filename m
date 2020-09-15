From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-qt and others: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Tue, 15 Sep 2020 20:03:33 +0000
Message-ID: <98067.c692948785@nixpkgs.nixlore.dev>
In-Reply-To: <98067@nixpkgs.nixlore.dev>
References: <98067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98067#issuecomment-692948785
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to c1a0dfadea3c0f56d5213a677dbbd7b3e89ee98f.
To me it looks like the removal of the let binding `libsForQt5 = pkgs.libsForQt514;` affects `pyqt5 = libsForQt5.callPackage ../development/python-modules/pyqt/5.x.nix { pythonPackages = self; };`, which affects maestral-qt transitively. There are some more use sites of `libsForQt5` in `python-packages.nix` so probably more packages could be affected.
@petabyteboy , any thoughts on this?
