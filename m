From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decoupling desktopManagers/displayManagers from xorg
Date: Fri, 16 Aug 2024 15:12:00 +0000
Message-ID: <102542.c2293691348@nixpkgs.nixlore.dev>
In-Reply-To: <102542@nixpkgs.nixlore.dev>
References: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542#issuecomment-2293691348
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we only want people to choose wayland for 6 and xorg for 5

Afaik, Plasma 6 and Gnome both officially support running under X11 and Wayland. I remember it being a widely advertised feature that "X11 support is not going away" in both DEs. If running these DEs under X11 is an officially supported usage (even if it isn't the default), then it should be properly supported in the NixOS module system (imho).

---

Okay, so I am going to reveal my complete and utter lack of knowledge, but I feel that we need to take a look at some concrete examples of jank that is present in by the current system.

Here are a few examples:

1) If you only set
    ```nix
    services.displayManager.sddm.enable = true;
    ```
    without any other options, you will get an error that `SDDM requires either services.xserver.enable or services.displayManager.sddm.wayland.enable to be true`.

    In terms of UX, why is `xserver.enable` a global option, but `wayland.enable` is configured inside SDDM? And if the answer is "because wayland isn't a compositor", please explain why this doesn't apply to `services.displayManager.sddm.wayland`? Why is this an SDDM-specific option?

2) To enable X11 for Plasma 6 you need to set
    ```nix
    services.displayManager.defaultSession = "plasmax11";
    ```
    but for Gnome its apparently done with
    ```nix
    services.displayManager.gdm.wayland = false;
    ```

    Why is the default gnome session configured inside GDM? What if I'm using SDDM with Gnome? SDDM will default to the Wayland version of Gnome even if `sddm.wayland.enable = false` and `xserver.enable = true`. What if I am using Plasma with GDM? (∀X ∈ displayManagers ∀Y ∈ desktopManagers "What if I am using X with Y?")

    The list of possible session names that you can use as the `defaultSession` isn't very discoverable. How are you supposed to know to use the string `"plasmax11"` from reading the option docs, without reading the NixOS Wiki or the nixpkgs sources?

3) I am assuming that the fact that `displayManager.gdm` and `desktopManager.gnome` are located inside `xserver` and require setting `xserver.enable = true` despite using wayland by default is because they "need to properly opt into that" as you said, but this is quite jank nonetheless.

The current situation just doesn't feel all that elegant from the user's perspective. As a user, I don't want to learn/understand how to manually configure X11/Wayland support.

In my opinion, when it comes to graphical DEs, there are essentially three choices that the user has to make:

1) Which kind of graphical server do I want to use? (X11 or Wayland (or none/headless))
2) Which display manager do I want to use? (SDDM or GDM or ...)
3) Which desktop manager do I want to use? (Plasma or Gnome or ...)

If steps 1 and/or 2 are skipped, it is okay to automatically enable the default/recommended value for the chosen DE (in the most common case where only a single DE was enabled). If incompatible options are chosen, an error should be reported (with the possibility to manually force mismatching options for advanced users, of course).

Of course, the devil is in the details and there is infinite bike shedding potential hidden in the specific structure, semantics and naming of the relevant NixOS module options. :shrug:
