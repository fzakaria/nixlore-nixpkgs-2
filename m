From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Fri, 16 Aug 2024 20:46:17 +0000
Message-ID: <102542.c2294221867@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-2294221867
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afaik, Plasma 6 and Gnome both officially support running under X11 and Wayland. I remember it being a widely advertised feature that "X11 support is not going away" in both DEs. If running these DEs under X11 is an officially supported usage (even if it isn't the default), then it should be properly supported in the NixOS module system (imho).

Well, I don't think I ever tested Plasma 6 under xorg and I am one of the maintainers for it and I am opposed to make people big hopes that it is well tested. We are already pretty busy with testing the recommended way and fixing all the bugs that come up.

> 1. In terms of UX, why is `xserver.enable` a global option, but `wayland.enable` is configured inside SDDM?

Because xserver is a service that runs globally and the wayland sddm option just sets some config options and then sddm itself starts the compositor. https://github.com/NixOS/nixpkgs/blob/c3aa7b8938b17aebd2deecf7be0636000d62a2b9/nixos/modules/services/display-managers/sddm.nix#L45

> To enable X11 for Plasma 6 you need to set

IIRC you just need to enable xserver.

> Why is the default gnome session configured inside GDM?

No idea, ask a Gnome maintainer 🤷🏼 Probably historically reasons.

> What if I'm using SDDM with Gnome?

Then you are using custom things and tinkering which are hard to support and are not well tested.

> SDDM will default to the Wayland version of Gnome even if sddm.wayland.enable = false and xserver.enable = true. 

That option has nothing to do what software you are going to start but only influences if SDDM itself is running with xorg or wayland.

> What if I am using Plasma with GDM? (∀X ∈ displayManagers ∀Y ∈ desktopManagers "What if I am using X with Y?")

Then you are on your own and tinkering and if things break you can't expect to much support from the maintainers of either because they don't test that scenario well and it is probably not just change one thing.

> The list of possible session names that you can use as the defaultSession isn't very discoverable. How are you supposed to know to use the string "plasmax11" from reading the option docs, without reading the NixOS Wiki or the nixpkgs sources?

They are desktop files under ``/run/current-system/sw/share/xsessions/plasmax11.desktop`` or ``/run/current-system/sw/share/wayland-sessions/plasma.desktop``.

The assertion for that option will list all possible values. #335208

We can't precompile a list because it depends on the enabled desktops.

> I am assuming that the fact that displayManager.gdm and desktopManager.gnome are located inside xserver and require setting xserver.enable = true despite using wayland by default is because they "need to properly opt into that" as you said, but this is quite jank nonetheless.

Please get in touch with the gnome maintainers that they move those options. out of xserver.

> The current situation just doesn't feel all that elegant from the user's perspective. As a user, I don't want to learn/understand how to manually configure X11/Wayland support.

If you want to customize those settings then you kinda need to understand what you are doing as those options are usually pretty complicated to debug.

> 1. Which kind of graphical server do I want to use? (X11 or Wayland (or none/headless))

or they just stick to the default which are in the beginning probably most people are doing.

> 2. Which display manager do I want to use? (SDDM or GDM or ...)

All beginners and probably many after that will just be using what works best with their DE.

> 3. Which desktop manager do I want to use? (Plasma or Gnome or ...)

That's the decision that people really need to make. If they come from Windows I usually recommend Plasma and SDDM with that and if they come from Mac or want touch support then Gnome. If they have a pretty bad laptop then XFCE.

> with the possibility to manually force mismatching options for advanced users, of course

No. An assertion should be so well written that when it triggers it is almost certainly correct. Having to add options to silence assertions just proves that the assertion is bad and should be made less verbose and if that can't be done, be removed and the options description needs to be expanded.
