From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On the NixOS desktop install a default browser?
Date: Mon, 26 Oct 2020 04:38:32 +0000
Message-ID: <101729.c716298591@nixpkgs.nixlore.dev>
In-Reply-To: <101729@nixpkgs.nixlore.dev>
References: <101729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101729#issuecomment-716298591
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that this kind of opinionated layers (TLP, USBGuard, SANE, CUPS, Bluetooth…) can be useful and we might want to enable them by default for desktops but balancing everything will be hard.

Right, like there could be `roles` as a feature, or we could have users set properties about their system in configuration.nix `hardware.battery = true;` -> "enables an optimized profile for basically laptop batteries" || an option to tell nixos to not optimize my system leave it to me. 

> I think browser is more of a personal choice than something that comes with a DE (though some DEs ship their own browsers). Given that user needs to choose DE when creating their config, they can choose the browser as well (we already include Firefox in the generated configuration template). Additionally, there are really only two choices a “general” user would choose so having this kind of opinionated layer does not seem that useful to me.
>
> The reason we did that for the stores was not to install relevant software, but to not install useless software, which would be installed by default on other distros with working PackageKit integration.

I think the framing of this issue is a bit, well I think GNOME should ship a browser, and that being firefox. Pantheon also ships epiphany as a default browser (might back out on this since it doesn't work well in nixos). An interesting choice to harmonize in Plasma5 would be falkon https://www.falkon.org/. This at some point coalesces to having to introduce `environment.$desktop.excludePackages` everywhere or have some sort of option for a defaultBrowser.
Anyways, I get what you mean with just being a personal choice when it's just `add thing into systemPackages`, but I really don't think it would be too much code to have some semblance of a "blessed" program for NixOS. I do see some reasoning for doing that instead of "let's do it because... because yes" :grin:
