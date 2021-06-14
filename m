From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Mon, 14 Jun 2021 14:09:59 +0000
Message-ID: <113903.c860715935@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-860715935
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would love to have a “thing” that captures orphaned processes into a systemd-run context, but idk if you can change cgroups after the fact. Getting these cgroups right “by construction” will require a lot of patching and policy and setup to existing tools. 

You can, just not using systemd-run, you would directly use dbus, or can even change them by hands using sysfs

Tbh i'm not even sure how they do it by construction, when i used dbus interface, they only had option to add existing pid, probably should look into it again.

Also not sure orphanated is the right word, but yes you probably can do something to move processes to their own cgroups, but doing it the "right way" ™ would require some thinking process.

I will try to look into it, i think some daemon that moves processes from a window manager scope to different scopes should be easily implementable, albeit sounds like a stupid hack.

Well at least GNOME and KDE Plasma have their management thing, like the one i made for xmonad, so oomd can safely enabled for them.
Actually my hack was directly inspired by their session management.

EDIT:
Also oomd wont kill your apps if you haven't made it do so by setting `ManagedOOMSwap`, it will just report that your system is in low memory condition.

I think the best is to enable it in the systemd derivation as a feature, and add nixos module that will configure and run it.
