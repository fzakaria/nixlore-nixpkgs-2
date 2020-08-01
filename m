From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xinit: startx upstream script creates a buggy X environment and requires patching
Date: Sat, 01 Aug 2020 20:56:57 +0000
Message-ID: <94375.c667586149@nixpkgs.nixlore.dev>
In-Reply-To: <94375@nixpkgs.nixlore.dev>
References: <94375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94375#issuecomment-667586149
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's broken. The point of the startx (pseudo-)display-manager is to give users compete freedom - and responsibility - to define their session setup via their own ~/.xinitrc. It is *not* an option that is supposed to work out of the box.

See the documentation of `services.xserver.displayManager.startx.enable`:

> Description:
  Whether to enable the dummy "startx" pseudo-display manager,
  which allows users to start X manually via the "startx" command
  from a vt shell. The X server runs under the user's id, not as root.
  The user must provide a ~/.xinitrc file containing session startup
  commands, see startx(1). This is not automatically generated
  from the desktopManager and windowManager settings.

So setting up dbus etc. is up to the user here. Just provide your own .xinitrc and do whatever you want.

I would prefer not to include any particular session setup code in the system-wide X configs  by default so users have full control. Otherwise we would have to make general assumptions about what all users want to do with their X session, which I feel is somewhat contrary to the do-it-yourself approach of  `displayManager.startx`.
