From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Thu, 06 Apr 2023 14:31:26 +0000
Message-ID: <222536.c1499159398@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1499159398
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your config @GoogleBot42, this was indeed very insightful. A short update on the matter:

- When using multiple BSS, hostapd most devices require you to set each `bssid` manually. OpenWRT always does this, so even if it could be deduced automatically on some cards, we might want to consider forcing this, too. There seems to be a non-trivial way of acquiring the correct MAC addresses (see [openwrt's implementation](https://github.com/openwrt/openwrt/blob/3b212db232a7c82935c474f081dd72092ea761d9/package/kernel/mac80211/files/lib/netifd/wireless/mac80211.sh#L537)). The first two octets seem to be modified resulting in `00:`, `02:`, `06:`, ... for my card.
- There are some hidden interface naming restrictions. The first BSS must be named like an existing kernel interface (e.g. wlan1), from which hostapd deduces the radio. All secondary BSS are usually named `$primaryName-$n` (e.g. `wlan1-1`), but I've found `wlan_0` and `wlantest` to also work, while `test` and `eth5` don't work. Seems to me as if the `wlan` prefix is required, but I couldn't find the reason or any proof yet.

So in conclusion I think:

- Deducing the bssid would be desirable, as it is non-trivial and could be done in `preStart` along with the other stuff. We can still give users the choice to configure it manually by adding a `bssid` option that defaults to "automatic" or similar.
- It would probably be a good idea to enforce this `$name-$n` naming scheme. I wouldn't deduce it automatically, since it is important that the user specifies (and thus knows) a deterministic name, so the interface can be configured by systemd or networkmanager using nix.

@GoogleBot42 Based on this information I think your config should work when you manually add the bssid assignments that OpenWRT generated. Same for the 2.4GHz using the respective addresses from OpenWRT. Could you confirm that?

```nix
#...
networks.wlan1.extraConfig = ''
  bssid=00:0a:52:08:38:33
'';
networks.wlan1-1.extraConfig = ''
  bssid=02:0a:52:08:38:33
'';
```
