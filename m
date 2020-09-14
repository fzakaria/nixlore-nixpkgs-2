From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nm-applet: starts the applet with Appindicator support
Date: Mon, 14 Sep 2020 22:45:12 +0000
Message-ID: <98004.c692354025@nixpkgs.nixlore.dev>
In-Reply-To: <98004@nixpkgs.nixlore.dev>
References: <98004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98004#issuecomment-692354025
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is the difference if this is used in an environment without appindicator support?
> > For example, I don't need this in Pantheon. Should this instead be turned into an option?
> 
> (I have edited your message above by accident :( but restored it from the e-mail, sorry)
> 
> I have tested on Fluxbox, Awesome, Xfce, Mate and Enlightenment. Works normally on all of them with the `--indicator`. My conclusion is that it does not need to be a module option. It can always be turned on.

I believe it for sure requires appindicator support to exist somewhere in the DE, and what I meant was there are desktops that I believe don't need it. According to git log at https://github.com/GNOME/network-manager-applet/commit/be72dcb896f7db59084f48eb1fdc718d88c89430 the `--indicator` flag is intended to be a feature where you can "switch between indicator and status icon at runtime". So this change would always force it to use the indicator, but maybe someone wants to use the status icon. It seems to be configurable in that manner that I think it **should** have an option, but we could probably turn it on by default.
