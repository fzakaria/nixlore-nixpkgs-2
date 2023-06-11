From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sun, 11 Jun 2023 12:55:59 +0000
Message-ID: <222536.c1586155039@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1586155039
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The whole config is order dependent. If you write bss=wlan0_a you enter a new context which allows most (not all) options to be respecified for that sub-configuration

I just saw this PR now after writing my own module for hostapd, which does use the settings attrset style. What I do in this case is just sort the keys based on a custom order which has bss at the top among other things before emitting them to the file.

The only thing mine doesn't have yet is repeating multiple values which could be handled by making options take a list of values which then gets emitted as multiple keys, like services.dnsmasq.settings.

Here's my module: https://git.dblsaiko.net/systems/tree/configurations/turris/hostapd.nix?h=turris&id=ad758d88663bdef4fe465cc79ca77328ff5f9296

And example usage: https://git.dblsaiko.net/systems/tree/configurations/turris/wifi.nix?h=turris&id=ad758d88663bdef4fe465cc79ca77328ff5f9296
