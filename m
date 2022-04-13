From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 01:40:04 +0000
Message-ID: <161788.c1097462662@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097462662
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * (@ckiee) network took a while to initialize, so calamares started up before network, is complaining about the lack of network and not letting me proceed even though it's now up.

I do have the option to not make it a hard dependency, however this would allow for a user to attempt an installation without internet, which would fail. For this to work there would need to be an upstream change allowing for dynamic condition checking.

> * (@ckiee) restarting calamares and continuing, the sidebar colors look pretty bad/out of place? maybe some shadow or an outline would make it look less crude.

I used colors from the NixOS artwork repo, but I don't have any ui design experience, just used some assets from the website as a placeholder until someone more capable can revamp it :)

> * (@ckiee) after restarting, there are two generations just there without me having booted even once?

This is due to the way that the modules work, first it installs a completely empty version of NixOS (what you see as generation 1). Then calamares does its thing setting stuff up. Then we change the `configuration.nix` and rebuilt with all the selected changes (generation 2). Although I did make the module run `nix-collect-garbage -d` to delete generation 1, so I'm not sure why it's still showing up. Generation 2 should be your only option. Does anyone know some way to hard reset the generation counter?

As for the keyboard issues, not sure why it was set up automatically, since according to the configs I set it should just default to `America/New_York`. For gdm, have you ever installed NixOS normally with a Hebrew keyboard layout? And if so any ideas on what made it work? The only alternatives I can think of is instead of setting the system keyboard, setting GNOME specific keyboard with gsettings, but then would need to figure something out for the rest of the desktop environments as well.

For the second clip it seems the intaller language was also set to Hebrew automatically for some reason. I'll look into why it's not respecting the config.
